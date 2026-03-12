import express from "express";
import { pool } from "../db/pool.js";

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

function normalizeManualResult(value) {
  const s = String(value || "").trim().toUpperCase();
  if (s === "PASS" || s === "PASSED") return "PASS";
  if (s === "FAIL" || s === "FAILED") return "FAIL";
  return null;
}

/* ===========================
   MANUAL ROW UPSERT
=========================== */
router.post("/row", async (req, res) => {
  const component = String(req.body?.component || "").trim().toLowerCase();
  const version = String(req.body?.version || "").trim();
  const vm_name = String(req.body?.vm_name || "").trim();
  const test_name = String(req.body?.test_name || "").trim();
  const test_result = normalizeManualResult(req.body?.test_result);
  const comment = String(req.body?.comment || "").trim();

  if (!["neo", "gold"].includes(component)) {
    return res.status(400).json({ ok: false, error: "component must be neo or gold" });
  }
  if (!version || !vm_name || !test_name || !test_result) {
    return res.status(400).json({
      ok: false,
      error: "version, vm_name, test_name, and valid test_result are required",
    });
  }

  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();

    const [runRows] = await conn.query(
      `
      SELECT id
      FROM test_runs
      WHERE component = ?
        AND version = ?
        AND vm_name = ?
        AND run_type = 'manual'
        AND superseded = 0
      ORDER BY id DESC
      LIMIT 1
      `,
      [component, version, vm_name],
    );

    let runId = runRows[0]?.id || null;
    if (!runId) {
      const [insertRun] = await conn.execute(
        `
        INSERT INTO test_runs
          (component, run_type, version, vm_name, overall_result, run_timestamp, superseded)
        VALUES (?, 'manual', ?, ?, 'PASS', NOW(), 0)
        `,
        [component, version, vm_name],
      );
      runId = insertRun.insertId;
    }

    const [existingTest] = await conn.query(
      `
      SELECT id
      FROM test_cases
      WHERE test_run_id = ?
        AND source = 'manual'
        AND test_name = ?
      ORDER BY id DESC
      LIMIT 1
      `,
      [runId, test_name],
    );

    if (existingTest[0]?.id) {
      await conn.execute(
        `
        UPDATE test_cases
        SET test_result = ?, comments = ?
        WHERE id = ?
        `,
        [test_result, comment || null, existingTest[0].id],
      );
    } else {
      await conn.execute(
        `
        INSERT INTO test_cases
          (test_run_id, test_name, test_result, duration, source, comments)
        VALUES (?, ?, ?, NULL, 'manual', ?)
        `,
        [runId, test_name, test_result, comment || null],
      );
    }

    const [[agg]] = await conn.query(
      `
      SELECT
        CASE WHEN SUM(test_result = 'FAIL') > 0 THEN 'FAIL' ELSE 'PASS' END AS overall_result
      FROM test_cases
      WHERE test_run_id = ?
      `,
      [runId],
    );

    await conn.execute(
      `
      UPDATE test_runs
      SET overall_result = ?, run_timestamp = NOW()
      WHERE id = ?
      `,
      [agg?.overall_result || "PASS", runId],
    );

    if (comment) {
      await conn.execute(
        `
        INSERT INTO manual_metadata (test_run_id, comment)
        VALUES (?, ?)
        `,
        [runId, `${test_name}: ${comment}`.slice(0, 65000)],
      );
    }

    await conn.commit();
    return res.json({
      ok: true,
      test_run_id: runId,
      test_name,
      test_result,
      updated_existing_test: Boolean(existingTest[0]?.id),
    });
  } catch (e) {
    await conn.rollback();
    console.error("❌ /api/manual/row error:", e);
    return res.status(500).json({ ok: false, error: "Manual row entry failed" });
  } finally {
    conn.release();
  }
});

/* ===========================
   MANUAL VMs
=========================== */
router.get("/vms", async (req, res) => {
  try {
    const component = req.query.component;
    const version = req.query.version;
    const vv = versionVariants(version);

    if (!component || !version) {
      return res.status(400).json({ ok: false, error: "Missing params" });
    }

    const [rows] = await pool.query(`
      SELECT
        vm_name,
        CASE
          WHEN SUM(overall_result = 'FAIL') > 0 THEN 'FAIL'
          ELSE 'PASS'
        END AS overall_result
      FROM test_runs
      WHERE component = ?
        AND version IN (?, ?)
        AND run_type = 'manual'
        AND superseded = 0
      GROUP BY vm_name
      ORDER BY vm_name
    `, [component, vv.a, vv.b]);

    res.json({ ok: true, data: rows });
  } catch (e) {
    console.error("❌ /api/manual/vms error:", e);
    res.status(500).json({ ok: false });
  }
});

/* ===========================
   MANUAL TESTS
=========================== */
router.get("/tests", async (req, res) => {
  try {
    const component = req.query.component;
    const version = req.query.version;
    const vv = versionVariants(version);
    const vm = req.query.vm;

    const page = parseInt(req.query.page || "1", 10);
    const limit = parseInt(req.query.limit || "20", 10);
    const offset = (page - 1) * limit;

    if (!component || !version || !vm) {
      return res.status(400).json({ ok: false, error: "Missing params" });
    }

    // total count
    const [[{ total }]] = await pool.query(
      `
      SELECT COUNT(*) AS total
      FROM test_runs tr
      JOIN test_cases tc ON tc.test_run_id = tr.id
      WHERE tr.component = ?
        AND tr.version IN (?, ?)
        AND tr.vm_name = ?
        AND tr.run_type = 'manual'
        AND tr.superseded = 0
      `,
      [component, vv.a, vv.b, vm]
    );

    // paged data
    const [rows] = await pool.query(
      `
      SELECT
        tc.test_name,
        tc.test_result,
        tc.comments
      FROM test_runs tr
      JOIN test_cases tc ON tc.test_run_id = tr.id
      WHERE tr.component = ?
        AND tr.version IN (?, ?)
        AND tr.vm_name = ?
        AND tr.run_type = 'manual'
        AND tr.superseded = 0
      ORDER BY tc.test_name
      LIMIT ? OFFSET ?
      `,
      [component, vv.a, vv.b, vm, limit, offset]
    );

    res.json({
      ok: true,
      data: rows,
      page,
      limit,
      total
    });
  } catch (e) {
    console.error("❌ manual/tests paging error:", e);
    res.status(500).json({ ok: false });
  }
});


export default router;
