import express from "express";
import { pool } from "../db/pool.js";
import { extractPipelineTags } from "../utils/runTags.js";

const router = express.Router();

function versionVariants(input) {
  const text = String(input || "").trim();
  if (!text) return { a: "", b: "" };
  const parts = text.split(".");
  if (parts.length === 3) {
    return { a: text, b: `${parts[0]}.${parts[1]}.0.${parts[2]}` };
  }
  if (parts.length === 4 && parts[2] === "0") {
    return { a: text, b: `${parts[0]}.${parts[1]}.${parts[3]}` };
  }
  return { a: text, b: text };
}

function tagSignature(tags) {
  return Array.from(new Set((tags || []).map((t) => String(t).trim().toUpperCase()).filter(Boolean)))
    .sort()
    .join("|");
}

function emptyStats() {
  return { passed: 0, failed: 0, skipped: 0, total: 0 };
}

async function loadRunStats(runIds = []) {
  if (!Array.isArray(runIds) || runIds.length === 0) {
    return new Map();
  }

  const [rows] = await pool.query(
    `
    SELECT
      tr.id AS run_id,
      SUM(CASE WHEN tc.test_result = 'PASS' THEN 1 ELSE 0 END) AS passed,
      SUM(CASE WHEN tc.test_result = 'FAIL' THEN 1 ELSE 0 END) AS failed,
      SUM(CASE WHEN tc.test_result = 'SKIP' THEN 1 ELSE 0 END) AS skipped,
      COUNT(tc.id) AS total
    FROM test_runs tr
    LEFT JOIN test_cases tc ON tc.test_run_id = tr.id
    WHERE tr.id IN (?)
    GROUP BY tr.id
    `,
    [runIds],
  );

  const map = new Map();
  for (const r of rows) {
    map.set(Number(r.run_id), {
      passed: Number(r.passed || 0),
      failed: Number(r.failed || 0),
      skipped: Number(r.skipped || 0),
      total: Number(r.total || 0),
    });
  }
  return map;
}

/* ===========================
   SDK VERSIONS
=========================== */
router.get("/versions", async (req, res) => {
  try {
    const component = (req.query.component || "").toLowerCase();
    if (!["neo", "gold"].includes(component)) {
      return res.status(400).json({ ok: false });
    }

    const runTypes = component === "gold"
      ? ["sdk", "wpsgold", "manual"]
      : ["sdk", "wps", "wps_arm", "manual"];

    const [rows] = await pool.query(`
      WITH normalized_runs AS (
        SELECT
          id,
          CASE
            WHEN version IS NULL THEN NULL
            WHEN (LENGTH(version) - LENGTH(REPLACE(version, '.', ''))) = 2
              THEN CONCAT(SUBSTRING_INDEX(version, '.', 2), '.0.', SUBSTRING_INDEX(version, '.', -1))
            ELSE version
          END AS version_normalized,
          overall_result
        FROM test_runs
        WHERE component = ?
          AND run_type IN (?)
          AND superseded = 0
      )
      ,run_status AS (
        SELECT
          nr.id,
          nr.version_normalized,
          CASE
            WHEN SUM(CASE WHEN tc.test_result = 'FAIL' THEN 1 ELSE 0 END) > 0 THEN 'FAIL'
            ELSE nr.overall_result
          END AS effective_overall_result
        FROM normalized_runs nr
        LEFT JOIN test_cases tc ON tc.test_run_id = nr.id
        GROUP BY nr.id, nr.version_normalized, nr.overall_result
      )
      SELECT
        version_normalized AS version,
        CASE
          WHEN SUM(effective_overall_result = 'FAIL') > 0 THEN 'FAIL'
          ELSE 'PASS'
        END AS overall_result
      FROM run_status
      GROUP BY version_normalized
      ORDER BY version_normalized DESC
    `, [component, runTypes]);

    res.json({ ok: true, data: rows });
  } catch (e) {
    console.error(e);
    res.status(500).json({ ok: false });
  }
});

/* ===========================
   SDK VMs
=========================== */
router.get("/sdk/vms", async (req, res) => {
  try {
    const component = (req.query.component || "").toLowerCase();
    const version = req.query.version;
    const vv = versionVariants(version);

    if (!component || !version) {
      return res.status(400).json({ ok: false });
    }

    const [rows] = await pool.query(`
      SELECT
        id,
        vm_name,
        pipeline_name,
        overall_result
      FROM test_runs
      WHERE component = ?
        AND version IN (?, ?)
        AND run_type = 'sdk'
        AND superseded = 0
      ORDER BY vm_name, id DESC
    `, [component, vv.a, vv.b]);

    const grouped = new Map();
    for (const r of rows) {
      const tags = extractPipelineTags(r.pipeline_name);
      const sig = tagSignature(tags);
      const key = `${r.vm_name}::${sig}`;
      if (!grouped.has(key)) {
        // Query is already sorted with latest id first, keep latest run for this VM+tag variant.
        grouped.set(key, {
          vm_name: r.vm_name,
          overall_result: r.overall_result,
          tags: Array.from(new Set(tags)),
          run_id: Number(r.id),
          ...emptyStats(),
        });
      }
    }

    const data = Array.from(grouped.values());
    const statsByRun = await loadRunStats(data.map((d) => d.run_id));
    for (const row of data) {
      const stats = statsByRun.get(Number(row.run_id)) || emptyStats();
      row.passed = stats.passed;
      row.failed = stats.failed;
      row.skipped = stats.skipped;
      row.total = stats.total;
      if (row.failed > 0) {
        row.overall_result = "FAIL";
      }
    }

    data.sort((a, b) => {
      if (a.vm_name === b.vm_name) {
        return tagSignature(a.tags).localeCompare(tagSignature(b.tags));
      }
      return String(a.vm_name).localeCompare(String(b.vm_name));
    });

    res.json({ ok: true, data });
  } catch (e) {
    console.error(e);
    res.status(500).json({ ok: false });
  }
});


/* ===========================
   SDK TESTS
=========================== */

/* ===========================
   SDK TESTS (FINAL, CORRECT)
=========================== */
router.get("/sdk/tests", async (req, res) => {
  try {
    const component = req.query.component;
    const version = req.query.version;
    const vv = versionVariants(version);
    const vm = req.query.vm;
    const runId = Number(req.query.run_id || 0);
    const page = parseInt(req.query.page) || 1;
    const limit = parseInt(req.query.limit) || 20;
    const offset = (page - 1) * limit;

    if (!component || !version || (!vm && !runId)) {
      return res.status(400).json({ ok: false, error: "Missing params" });
    }

    // Get total count
    const countSql = runId
      ? `
      SELECT COUNT(*) as total
      FROM test_runs tr
      JOIN test_cases tc ON tc.test_run_id = tr.id
      WHERE tr.id = ?
        AND tr.component = ?
        AND tr.run_type = 'sdk'
        AND tr.superseded = 0
      `
      : `
      SELECT COUNT(*) as total
      FROM test_runs tr
      JOIN test_cases tc ON tc.test_run_id = tr.id
      WHERE tr.component = ?
        AND tr.version IN (?, ?)
        AND tr.vm_name = ?
        AND tr.run_type = 'sdk'
        AND tr.superseded = 0
      `;
    const countParams = runId ? [runId, component] : [component, vv.a, vv.b, vm];
    const [countRows] = await pool.query(countSql, countParams);
    const total = countRows[0].total;

    // Get paginated results
    const rowsSql = runId
      ? `
      SELECT
        tc.test_name,
        tc.test_result,
        tc.category,
        tc.skip_reason
      FROM test_runs tr
      JOIN test_cases tc ON tc.test_run_id = tr.id
      WHERE tr.id = ?
        AND tr.component = ?
        AND tr.run_type = 'sdk'
        AND tr.superseded = 0
      ORDER BY tc.test_name
      LIMIT ? OFFSET ?
      `
      : `
      SELECT
        tc.test_name,
        tc.test_result,
        tc.category,
        tc.skip_reason
      FROM test_runs tr
      JOIN test_cases tc ON tc.test_run_id = tr.id
      WHERE tr.component = ?
        AND tr.version IN (?, ?)
        AND tr.vm_name = ?
        AND tr.run_type = 'sdk'
        AND tr.superseded = 0
      ORDER BY tc.test_name
      LIMIT ? OFFSET ?
      `;
    const rowsParams = runId
      ? [runId, component, limit, offset]
      : [component, vv.a, vv.b, vm, limit, offset];
    const [rows] = await pool.query(rowsSql, rowsParams);

    const tagSql = runId
      ? `
      SELECT pipeline_name
      FROM test_runs
      WHERE id = ?
        AND component = ?
        AND run_type = 'sdk'
        AND superseded = 0
      `
      : `
      SELECT DISTINCT pipeline_name
      FROM test_runs
      WHERE component = ?
        AND version IN (?, ?)
        AND vm_name = ?
        AND run_type = 'sdk'
        AND superseded = 0
      `;
    const tagParams = runId ? [runId, component] : [component, vv.a, vv.b, vm];
    const [tagRows] = await pool.query(tagSql, tagParams);
    const tagSet = new Set();
    for (const tr of tagRows) {
      extractPipelineTags(tr.pipeline_name).forEach((t) => tagSet.add(t));
    }

    res.json({ 
      ok: true, 
      data: rows,
      page,
      limit,
      total,
      totalPages: Math.ceil(total / limit),
      tags: Array.from(tagSet)
    });
  } catch (err) {
    console.error("❌ /api/sdk/tests error:", err);
    res.status(500).json({ ok: false });
  }
});

/* ===========================
   WPS VMs
=========================== */
router.get("/wps/vms", async (req, res) => {
  try {
    const component = (req.query.component || "").toLowerCase();
    const version = req.query.version;
    const vv = versionVariants(version);
    const wpsVersion = req.query.wps_version;
    const arch = req.query.arch;

    if (!component || !version || !wpsVersion || !arch) {
      return res.status(400).json({ ok: false, error: "Missing params" });
    }

    const runType = component === "gold"
      ? "wpsgold"
      : (arch === "arm" ? "wps_arm" : "wps");

    const archFilterSql = component === "gold"
      ? (arch === "arm" ? " AND LOWER(vm_name) LIKE '%arm%'" : " AND LOWER(vm_name) NOT LIKE '%arm%'")
      : "";

    const [rows] = await pool.query(`
      SELECT
        id,
        vm_name,
        pipeline_name,
        overall_result
      FROM test_runs
      WHERE component = ?
        AND version IN (?, ?)
        AND wps_version = ?
        AND run_type = ?
        ${archFilterSql}
        AND superseded = 0
      ORDER BY vm_name, id DESC
    `, [component, vv.a, vv.b, wpsVersion, runType]);

    const grouped = new Map();
    for (const r of rows) {
      const tags = extractPipelineTags(r.pipeline_name);
      const sig = tagSignature(tags);
      const key = `${r.vm_name}::${sig}`;
      if (!grouped.has(key)) {
        grouped.set(key, {
          vm_name: r.vm_name,
          overall_result: r.overall_result,
          tags: Array.from(new Set(tags)),
          run_id: Number(r.id),
          ...emptyStats(),
        });
      }
    }

    const data = Array.from(grouped.values());
    const statsByRun = await loadRunStats(data.map((d) => d.run_id));
    for (const row of data) {
      const stats = statsByRun.get(Number(row.run_id)) || emptyStats();
      row.passed = stats.passed;
      row.failed = stats.failed;
      row.skipped = stats.skipped;
      row.total = stats.total;
      if (row.failed > 0) {
        row.overall_result = "FAIL";
      }
    }

    data.sort((a, b) => {
      if (a.vm_name === b.vm_name) {
        return tagSignature(a.tags).localeCompare(tagSignature(b.tags));
      }
      return String(a.vm_name).localeCompare(String(b.vm_name));
    });

    res.json({ ok: true, data });
  } catch (e) {
    console.error("❌ /api/wps/vms error:", e);
    res.status(500).json({ ok: false });
  }
});


/* ===========================
   WPS TESTS
=========================== */
router.get("/wps/tests", async (req, res) => {
  try {
    const component = req.query.component;
    const version   = req.query.version;
    const vv = versionVariants(version);
    const wpsVersion = req.query.wps_version;
    const arch      = req.query.arch;
    const vm        = req.query.vm;
    const runId = Number(req.query.run_id || 0);

    const page  = parseInt(req.query.page) || 1;
    const limit = parseInt(req.query.limit) || 20;
    const offset = (page - 1) * limit;

    if (!component || !version || !wpsVersion || !arch || (!vm && !runId)) {
      return res.status(400).json({ ok: false, error: "Missing params" });
    }

    const runType = String(component).toLowerCase() === "gold"
      ? "wpsgold"
      : (arch === "arm" ? "wps_arm" : "wps");

    const archFilterSql = String(component).toLowerCase() === "gold"
      ? (arch === "arm" ? " AND LOWER(tr.vm_name) LIKE '%arm%'" : " AND LOWER(tr.vm_name) NOT LIKE '%arm%'")
      : "";

    const countSql = runId
      ? `
      SELECT COUNT(*) AS total
      FROM test_runs tr
      JOIN test_cases tc ON tc.test_run_id = tr.id
      WHERE tr.id = ?
        AND tr.component = ?
        AND tr.run_type = ?
        ${archFilterSql}
        AND tr.superseded = 0
      `
      : `
      SELECT COUNT(*) AS total
      FROM test_runs tr
      JOIN test_cases tc ON tc.test_run_id = tr.id
      WHERE tr.component = ?
        AND tr.version IN (?, ?)
        AND tr.wps_version = ?
        AND tr.vm_name = ?
        AND tr.run_type = ?
        ${archFilterSql}
        AND tr.superseded = 0
      `;
    const countParams = runId
      ? [runId, component, runType]
      : [component, vv.a, vv.b, wpsVersion, vm, runType];
    const [countRows] = await pool.query(countSql, countParams);

    const total = countRows[0].total;
    const totalPages = Math.ceil(total / limit);

    // paged data
    const rowsSql = runId
      ? `
      SELECT
        tc.test_name,
        tc.test_result,
        tc.category,
        tc.skip_reason
      FROM test_runs tr
      JOIN test_cases tc ON tc.test_run_id = tr.id
      WHERE tr.id = ?
        AND tr.component = ?
        AND tr.run_type = ?
        ${archFilterSql}
        AND tr.superseded = 0
      ORDER BY tc.test_name
      LIMIT ? OFFSET ?
      `
      : `
      SELECT
        tc.test_name,
        tc.test_result,
        tc.category,
        tc.skip_reason
      FROM test_runs tr
      JOIN test_cases tc ON tc.test_run_id = tr.id
      WHERE tr.component = ?
        AND tr.version IN (?, ?)
        AND tr.wps_version = ?
        AND tr.vm_name = ?
        AND tr.run_type = ?
        ${archFilterSql}
        AND tr.superseded = 0
      ORDER BY tc.test_name
      LIMIT ? OFFSET ?
      `;
    const rowsParams = runId
      ? [runId, component, runType, limit, offset]
      : [component, vv.a, vv.b, wpsVersion, vm, runType, limit, offset];
    const [rows] = await pool.query(rowsSql, rowsParams);

    const tagSql = runId
      ? `
      SELECT pipeline_name
      FROM test_runs tr
      WHERE tr.id = ?
        AND tr.component = ?
        AND tr.run_type = ?
        ${archFilterSql}
        AND tr.superseded = 0
      `
      : `
      SELECT DISTINCT pipeline_name
      FROM test_runs tr
      WHERE tr.component = ?
        AND tr.version IN (?, ?)
        AND tr.wps_version = ?
        AND tr.vm_name = ?
        AND tr.run_type = ?
        ${archFilterSql}
        AND tr.superseded = 0
      `;
    const tagParams = runId
      ? [runId, component, runType]
      : [component, vv.a, vv.b, wpsVersion, vm, runType];
    const [tagRows] = await pool.query(tagSql, tagParams);
    const tagSet = new Set();
    for (const tr of tagRows) {
      extractPipelineTags(tr.pipeline_name).forEach((t) => tagSet.add(t));
    }

    res.json({
      ok: true,
      data: rows,
      page,
      limit,
      total,
      totalPages,
      tags: Array.from(tagSet)
    });

  } catch (err) {
    console.error("❌ /api/wps/tests error:", err);
    res.status(500).json({ ok: false });
  }
});

/* ===========================
   WPS VERSIONS
=========================== */
router.get("/wps/versions", async (req, res) => {
  try {
    const component = (req.query.component || "").toLowerCase();
    const version = req.query.version;
    const vv = versionVariants(version);

    if (!component || !version) {
      return res.status(400).json({ ok: false, error: "Missing params" });
    }

    const runTypes = component === "gold" ? ["wpsgold"] : ["wps", "wps_arm"];
    const [rows] = await pool.query(
      `
      SELECT DISTINCT wps_version
      FROM test_runs
      WHERE component = ?
        AND version IN (?, ?)
        AND run_type IN (?)
        AND superseded = 0
        AND wps_version IS NOT NULL
      ORDER BY wps_version DESC
      `,
      [component, vv.a, vv.b, runTypes],
    );

    res.json({
      ok: true,
      data: rows.map((r) => r.wps_version)
    });
  } catch (e) {
    console.error("❌ /api/wps/versions error:", e);
    res.status(500).json({ ok: false });
  }
});


export default router;
