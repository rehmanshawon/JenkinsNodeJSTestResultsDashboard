import express from "express";
import multer from "multer";
import xlsx from "xlsx";
import { pool } from "../db/pool.js";

const router = express.Router();
const upload = multer({ storage: multer.memoryStorage() });

function normResult(v) {
  const s = String(v || "").trim().toLowerCase();
  if (s === "pass" || s === "passed") return "PASS";
  if (s === "fail" || s === "failed") return "FAIL";
  return null;
}

function findHeaderIndex(headers, candidates) {
  const lower = headers.map((h) => String(h || "").trim().toLowerCase());
  for (const c of candidates) {
    const i = lower.indexOf(c.toLowerCase());
    if (i >= 0) return i;
  }
  return -1;
}

/**
 * POST /api/manual/excel
 * form-data:
 * - component: neo|gold
 * - version: 26.1.0.315
 * - vm_name: Win11x64-25H2   (required unless excel has VM column)
 * - file: .xlsx
 */
router.post("/excel", upload.single("file"), async (req, res) => {
  try {
    const { component, version, vm_name } = req.body;

    if (!component || !version) {
      return res.status(400).json({ ok: false, error: "component and version are required" });
    }
    if (!req.file) {
      return res.status(400).json({ ok: false, error: "file is required" });
    }

    const wb = xlsx.read(req.file.buffer, { type: "buffer" });
    const sheetName = wb.SheetNames[0];
    const ws = wb.Sheets[sheetName];

    // Read rows as arrays (first row is headers)
    const rows = xlsx.utils.sheet_to_json(ws, { header: 1, blankrows: false });

    if (!rows.length) {
      return res.status(400).json({ ok: false, error: "empty sheet" });
    }

    const headers = rows[0];

    const idxTest = findHeaderIndex(headers, ["test scenario", "test", "test name"]);
    const idxStatus = findHeaderIndex(headers, ["status (pass/fail)", "status", "result"]);
    const idxComment = findHeaderIndex(headers, ["comments / notes", "comments", "notes"]);
    const idxVm = findHeaderIndex(headers, ["vm", "os", "system"]);

    if (idxTest < 0 || idxStatus < 0) {
      return res.status(400).json({
        ok: false,
        error: "Excel must contain Test Scenario and Status columns",
      });
    }

    // Build entries
    const entries = [];
    for (let i = 1; i < rows.length; i++) {
      const r = rows[i] || [];
      const testName = r[idxTest];
      const status = r[idxStatus];
      const result = normResult(status);
      if (!testName || !result) continue;

      const rowVm = idxVm >= 0 ? r[idxVm] : null;
      const comment = idxComment >= 0 ? r[idxComment] : null;

      entries.push({
        vm: rowVm ? String(rowVm).trim() : null,
        name: String(testName).trim(),
        result,
        comment: comment ? String(comment).trim() : null,
      });
    }

    if (!entries.length) {
      return res.status(400).json({ ok: false, error: "No valid test rows found" });
    }

    // Decide VM strategy
    // If Excel has vm/os/system column, group by it.
    // Otherwise require vm_name and use it for all rows.
    let groups = new Map();

    if (idxVm >= 0) {
      for (const e of entries) {
        const key = e.vm || "";
        if (!key) continue;
        if (!groups.has(key)) groups.set(key, []);
        groups.get(key).push(e);
      }
      if (groups.size === 0) {
        return res.status(400).json({ ok: false, error: "VM column exists but values are empty" });
      }
    } else {
      if (!vm_name) {
        return res.status(400).json({
          ok: false,
          error: "vm_name is required because Excel has no VM/OS column",
        });
      }
      groups.set(String(vm_name).trim(), entries);
    }

    const conn = await pool.getConnection();
    const createdRunIds = [];

    try {
      await conn.beginTransaction();

      for (const [vm, tests] of groups.entries()) {
        // Override existing manual run for same key
        await conn.execute(
          `
          UPDATE test_runs
          SET superseded = 1
          WHERE component = ?
            AND run_type = 'manual'
            AND version = ?
            AND vm_name = ?
            AND superseded = 0
          `,
          [component, version, vm]
        );

        // Calculate overall as FAIL if any test fails
        const overall = tests.some((t) => t.result === "FAIL") ? "FAIL" : "PASS";

        // Insert new manual run
        const [runResult] = await conn.execute(
          `
          INSERT INTO test_runs
            (component, run_type, version, vm_name,
             overall_result, run_timestamp, superseded)
          VALUES (?, 'manual', ?, ?, ?, NOW(), 0)
          `,
          [component, version, vm, overall]
        );

        const runId = runResult.insertId;
        createdRunIds.push(runId);

        // Insert test cases
        for (const t of tests) {
          await conn.execute(
            `
            INSERT INTO test_cases
              (test_run_id, test_name, test_result, duration, source, comments)
            VALUES (?, ?, ?, ?, 'manual', ?)
            `,
            [runId, t.name, t.result, null, t.comment || null]
          );
        }

        // Store comments (combined) into manual_metadata if any exist
        const commentLines = tests
          .filter((t) => t.comment)
          .slice(0, 200)
          .map((t) => `${t.name}: ${t.comment}`);

        if (commentLines.length) {
          const combined = commentLines.join("\n").slice(0, 65000);
          await conn.execute(
            `
            INSERT INTO manual_metadata (test_run_id, comment)
            VALUES (?, ?)
            `,
            [runId, combined]
          );
        }
      }

      await conn.commit();
    } catch (e) {
      await conn.rollback();
      throw e;
    } finally {
      conn.release();
    }

    res.json({
      ok: true,
      created_runs: createdRunIds.length,
      test_run_ids: createdRunIds,
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ ok: false, error: "Manual Excel upload failed" });
  }
});

export default router;
