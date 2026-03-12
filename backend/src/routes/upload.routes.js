import express from "express";
import multer from "multer";
import { normalizeRun } from "../services/normalizeRun.js";
import { pool } from "../db/pool.js";
import { load as cheerioLoad } from "cheerio";
import { computeRunTags, withPipelineTags } from "../utils/runTags.js";

const router = express.Router();
const upload = multer();

function toMysqlDateTime(date) {
  return new Date(date).toISOString().slice(0, 19).replace("T", " ");
}

function normalizeVersionText(raw) {
  if (!raw) return null;
  const text = String(raw).replace(/,/g, ".").replace(/\s+/g, "").trim();
  if (!/^\d+(?:\.\d+)+$/.test(text)) return text;
  const parts = text.split(".");
  if (parts.length === 3) {
    return `${parts[0]}.${parts[1]}.0.${parts[2]}`;
  }
  return text;
}

function normalizeTestResult(raw) {
  const val = String(raw || "").trim();
  if (!val) return null;
  if (/skip|↩|↪|⤼/i.test(val)) return "SKIP";
  if (/fail|✘|✖|❌|x/i.test(val)) return "FAIL";
  if (/pass|✔|✓|✅/i.test(val)) return "PASS";
  const upper = val.toUpperCase();
  if (["PASS", "FAIL", "SKIP"].includes(upper)) return upper;
  return null;
}

function getHeaderIndexes(headers) {
  const normalized = headers.map((h) => String(h || "").toLowerCase().replace(/\s+/g, " ").trim());
  const findIdx = (patterns) => normalized.findIndex((h) => patterns.some((p) => p.test(h)));
  return {
    nameIdx: findIdx([/testcase/, /test name/, /^test$/]),
    resultIdx: findIdx([/test result/, /^result$/, /status/, /^testresult$/]),
    durationIdx: findIdx([/^time$/, /duration/]),
    categoryIdx: findIdx([/category/]),
    skipReasonIdx: findIdx([/skip reason/, /^reason$/]),
  };
}

/**
 * POST /api/testruns/upload
 * Accepts multipart form with file field `report` (report.html)
 * or raw HTML body (text/html).
 */
router.post("/upload", upload.single("report"), async (req, res) => {
  try {
    // token validation (same header as ingest)
    const token = req.header("X-INGEST-TOKEN");
    if (!token || token !== process.env.INGEST_TOKEN) {
      return res.status(401).json({ ok: false, error: "Invalid token" });
    }

    let html = null;
    if (req.file && req.file.buffer) {
      html = req.file.buffer.toString("utf8");
    } else if (req.is("text/html") || typeof req.body === "string") {
      html = typeof req.body === "string" ? req.body : null;
    } else if (
      req.body &&
      Object.keys(req.body).length > 0 &&
      req.body.report
    ) {
      html = req.body.report;
    }

    if (!html) {
      return res
        .status(400)
        .json({ ok: false, error: "No report.html provided" });
    }

    // Parse HTML with cheerio
    const $ = cheerioLoad(html);

    const body = req.body || {};

    // Basic heuristic extraction. This will need tuning for the project's report.html format.
    // Extract pipeline name (can be overridden by multipart form field)
    let pipeline_name =
      body.pipeline_name ||
      $("meta[name='pipeline_name']").attr("content") ||
      $("#pipeline-name").text().trim() ||
      null;

    // Extract parameters table (assumes a table with id 'parameters' or header 'Parameters')
    const parameters = {};
    $("table").each((i, table) => {
      const heading = $(table).prev("h3, h2, h4").first().text().toLowerCase();
      if (
        heading.includes("parameters") ||
        $(table).attr("id") === "parameters"
      ) {
        $(table)
          .find("tr")
          .each((_, tr) => {
            const tds = $(tr).find("td");
            if (tds.length >= 2) {
              const key = $(tds[0]).text().trim();
              const val = $(tds[1]).text().trim();
              if (key) parameters[key] = val;
            }
          });
      }
    });

    // Extract metadata-like values (e.g., wps/sdk versions) from text and artifact links
    const metadata = {};

    // Generic key/value extraction from all table rows to capture report summary fields
    const summaryMap = {};
    $("table tr").each((_, tr) => {
      const tds = $(tr).find("td");
      if (tds.length >= 2) {
        const key = $(tds[0]).text().trim().toLowerCase();
        const val = $(tds[1]).text().trim();
        if (key && val) summaryMap[key] = val;
      }
    });

    if (!parameters.branch && summaryMap["branch name"]) {
      parameters.branch = summaryMap["branch name"];
    }
    // find links that look like artifactory artifacts
    $("a[href]").each((_, a) => {
      const href = $(a).attr("href");
      if (!href) return;
      // SDK pattern examples:
      // - neo_26.1_li_315_SDK.zip
      // - mfesec_26.1_li_105_SDK.zip
      // - sec_26.3.0_li_100_SDK.zip
      const sdkMatch = href.match(
        /(neo|mfesec|sec)[_\-]?(\d+\.\d+(?:\.\d+)?)[_\-]li[_\-]?(\d+)[^/]*_?SDK/i,
      );
      if (sdkMatch) {
        metadata.sdk_component = String(sdkMatch[1]).toLowerCase();
        metadata.sdk_version = `${sdkMatch[2]}.${sdkMatch[3]}`;
      }

      // WPS pattern: wpsoemcd_1.35_li_38_CDImage.zip / wpsoemcmd_...
      const wpsMatch = href.match(
        /wpsoemc(?:d|md)[_\-]?(\d+)\.(\d+)[^/]*li[_\-]?(\d+)/i,
      );
      if (wpsMatch) {
        metadata.wps_version = `${wpsMatch[1]}.${wpsMatch[2]}.${wpsMatch[3]}`;
      }
    });

    // Parent SDK version for WPS grouping (neo/gold side)
    if (summaryMap["neo version"]) {
      metadata.parent_version = normalizeVersionText(summaryMap["neo version"]);
    }
    if (!metadata.parent_version && summaryMap["mfesec version"]) {
      metadata.parent_version = normalizeVersionText(summaryMap["mfesec version"]);
    }

    // Merge multipart form fields sent from Jenkins post step
    if (body.compileType) parameters.compileType = String(body.compileType).trim();
    if (body.compiletype) parameters.compileType = String(body.compiletype).trim();
    if (body.configRun) parameters.configRun = String(body.configRun).trim();
    if (body.branch) parameters.branch = String(body.branch).trim();
    if (body.enable_ASAN !== undefined) parameters.enable_ASAN = String(body.enable_ASAN).trim();
    if (body.enable_asan !== undefined) parameters.enable_asan = String(body.enable_asan).trim();
    if (body.enable_appverifier !== undefined) {
      parameters.enable_appverifier = String(body.enable_appverifier).trim();
    }
    if (body.datupdate_reboot) parameters.datupdate_reboot = String(body.datupdate_reboot).trim();
    if (body.dataupdate_reboot) parameters.datupdate_reboot = String(body.dataupdate_reboot).trim();
    if (body.datupdate_noreboot !== undefined) {
      parameters.datupdate_noreboot = String(body.datupdate_noreboot).trim();
    }
    if (body.dataupdate_noreboot !== undefined) {
      parameters.dataupdate_noreboot = String(body.dataupdate_noreboot).trim();
    }
    if (body.datupdate_scanning !== undefined) {
      parameters.datupdate_scanning = String(body.datupdate_scanning).trim();
    }
    if (body.dataupdate_scanning !== undefined) {
      parameters.dataupdate_scanning = String(body.dataupdate_scanning).trim();
    }
    if (body.artifactory_url) parameters.artifactory_url = String(body.artifactory_url).trim();
    if (body.artifactory_url_whql) {
      parameters.artifactory_url_whql = String(body.artifactory_url_whql).trim();
    }
    if (body.ladlebuild_url) parameters.ladlebuild_url = String(body.ladlebuild_url).trim();
    if (body.ladlebuild_number) {
      parameters.ladlebuild_number = String(body.ladlebuild_number).trim();
    }
    if (body.whqlsigned_version) {
      parameters.whqlsigned_version = String(body.whqlsigned_version).trim();
    }
    if (body.parent_version) {
      metadata.parent_version = normalizeVersionText(body.parent_version);
    }
    if (body.neo_version) {
      metadata.parent_version = normalizeVersionText(body.neo_version);
    }
    if (body.mfesec_version) {
      metadata.parent_version = normalizeVersionText(body.mfesec_version);
    }
    if (body.version && !metadata.parent_version) {
      const maybeParent = normalizeVersionText(body.version);
      if (/^\d+(\.\d+)+$/.test(maybeParent || "")) {
        metadata.parent_version = maybeParent;
      }
    }

    // Derive versions from Jenkins form field artifactory_url when needed
    if (!metadata.sdk_version && parameters.artifactory_url) {
      const sdkFromParam = parameters.artifactory_url.match(
        /(neo|mfesec|sec)[_\-]?(\d+\.\d+(?:\.\d+)?)[_\-]li[_\-]?(\d+)[^/]*_?SDK/i,
      );
      if (sdkFromParam) {
        metadata.sdk_component = String(sdkFromParam[1]).toLowerCase();
        metadata.sdk_version = `${sdkFromParam[2]}.${sdkFromParam[3]}`;
      }
    }
    if (!metadata.wps_version && parameters.artifactory_url) {
      const wpsFromParam = parameters.artifactory_url.match(
        /wpsoemc(?:d|md)[_\-]?(\d+)\.(\d+)[^/]*li[_\-]?(\d+)/i,
      );
      if (wpsFromParam) {
        metadata.wps_version = `${wpsFromParam[1]}.${wpsFromParam[2]}.${wpsFromParam[3]}`;
      }
    }

    // Extract VM name(s) - look for headers or table rows containing 'VM' or 'Host'
    const vmNames = [];
    $("table").each((_, table) => {
      const heading = $(table).prev("h3, h2, h4").first().text().toLowerCase();
      if (
        heading.includes("vm") ||
        heading.includes("vm list") ||
        heading.includes("hosts")
      ) {
        $(table)
          .find("tr")
          .each((_, tr) => {
            const tds = $(tr).find("td");
            if (tds.length >= 1) {
              const val = $(tds[0]).text().trim();
              if (val) vmNames.push(val);
            }
          });
      }
    });

    // Extract tests with category + skip reason when present.
    const tests = [];
    $("table").each((_, table) => {
      const rows = $(table).find("tr");
      if (rows.length < 2) return;

      const headerCells = $(rows[0]).find("th, td");
      const headers = [];
      headerCells.each((__, c) => headers.push($(c).text()));
      const idx = getHeaderIndexes(headers);

      if (idx.nameIdx < 0 || idx.resultIdx < 0) return;

      rows.slice(1).each((__, tr) => {
        const cols = $(tr).find("td");
        if (!cols.length) return;

        const byIndex = (i) => (i >= 0 && i < cols.length ? $(cols[i]).text().trim() : "");
        const name = byIndex(idx.nameIdx);
        const result = normalizeTestResult(byIndex(idx.resultIdx));
        const duration = byIndex(idx.durationIdx) || null;
        const category = byIndex(idx.categoryIdx) || null;
        const skip_reason = byIndex(idx.skipReasonIdx) || null;

        if (name && result) {
          tests.push({ name, result, duration, category, skip_reason });
        }
      });
    });

    // Fallback from report "Job URL" row if pipeline name isn't explicitly present
    if (!pipeline_name && summaryMap["job url"]) {
      const m = summaryMap["job url"].match(/\/job\/([^/]+)\//i);
      if (m) pipeline_name = m[1];
    }

    // Fallbacks
    const vm_name =
      body.vm_name ||
      body.VM_NAME ||
      body.Platforms ||
      body.platforms ||
      vmNames[0] ||
      $("meta[name='vm_name']").attr("content") ||
      null;
    let overall_result =
      $(".overall-result").text().trim() ||
      $("#overall-result").text().trim() ||
      (tests.length
        ? tests.some((t) => /fail/i.test(t.result))
          ? "FAIL"
          : "PASS"
        : null);
    if (!overall_result) {
      const failed = Number(String(summaryMap["tests failed"] || "").trim());
      const passed = Number(String(summaryMap["tests passed"] || "").trim());
      if (!Number.isNaN(failed) && failed > 0) overall_result = "FAIL";
      else if (!Number.isNaN(passed)) overall_result = "PASS";
    }
    const build_number = $("meta[name='build_number']").attr("content") || null;
    const branch_name = parameters.branch || parameters.branch_name || null;
    const run_timestamp = toMysqlDateTime(new Date());

    const payload = {
      build_number,
      vm_name,
      overall_result,
      pipeline_name,
      branch_name,
      run_timestamp,
      tests,
      parameters,
      metadata,
    };

    // Use normalizeRun to decide whether to ingest
    const norm = normalizeRun({ pipeline_name, parameters, metadata, vm_name });
    if (!norm.ingest) {
      return res.json({ ok: true, skipped: true, reason: norm.reason });
    }

    const { component, run_type, version, wps_version } = norm;
    const runTags = computeRunTags({ component, run_type, parameters, vm_name });
    const pipeline_name_db = withPipelineTags(pipeline_name, runTags);
    const { computeOverrideKey } = await import("../utils/overrideKey.js");
    const override_key = computeOverrideKey({
      pipeline_name,
      parameters,
      metadata,
      vm_name,
    });

    // Basic validation
    const missing = [];
    if (!component) missing.push("component");
    if (!run_type) missing.push("run_type");
    if (!version) missing.push("version");
    if (!vm_name) missing.push("vm_name");
    if (!overall_result) missing.push("overall_result");
    if (!run_timestamp) missing.push("run_timestamp");
    if (!Array.isArray(tests)) missing.push("tests");

    if (missing.length > 0) {
      return res
        .status(400)
        .json({
          ok: false,
          error: "Missing required fields after parsing",
          missing,
        });
    }

    const conn = await pool.getConnection();
    try {
      await conn.beginTransaction();

      // Re-run override: mark previous runs with same component, run_type, override_key, vm_name as superseded
      await conn.execute(
        `
        UPDATE test_runs
        SET superseded = 1
        WHERE component = ?
          AND run_type = ?
          AND override_key = ?
          AND vm_name = ?
          AND superseded = 0
        `,
        [component, run_type, override_key, vm_name],
      );

      const [runResult] = await conn.execute(
        `
          INSERT INTO test_runs
            (component, run_type, version, build_number, vm_name,
             overall_result, pipeline_name, branch, wps_version,
             run_timestamp, superseded, override_key)
          VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 0, ?)
          `,
        [
          component,
          run_type,
          version,
          build_number || null,
          vm_name,
          overall_result,
          pipeline_name_db || null,
          branch_name || null,
          wps_version || null,
          run_timestamp,
          override_key,
        ],
      );

      const testRunId = runResult.insertId;

      for (const t of tests) {
        if (!t.name || !t.result) continue;
        await conn.execute(
          `
          INSERT INTO test_cases
            (test_run_id, test_name, test_result, duration, source, category, skip_reason)
          VALUES (?, ?, ?, ?, ?, ?, ?)
          `,
          [
            testRunId,
            t.name,
            t.result,
            t.duration || null,
            run_type === "manual" ? "manual" : "automation",
            t.category || null,
            t.skip_reason || null,
          ],
        );
      }

      // Optionally push to Confluence if enabled
      try {
        const { pushRunToConfluence } =
          await import("../services/confluence.service.js");
        await pushRunToConfluence({
          component,
          version,
          run_type,
          vm_name,
          overall_result,
          timestamp: run_timestamp,
        });
      } catch (e) {
        console.warn("[Confluence] push failed:", e?.message || e);
      }

      await conn.commit();
      res.json({ ok: true, test_run_id: testRunId });
    } catch (err) {
      await conn.rollback();
      throw err;
    } finally {
      conn.release();
    }
  } catch (err) {
    console.error(err);
    res.status(500).json({ ok: false, error: "Upload ingestion failed" });
  }
});

export default router;
