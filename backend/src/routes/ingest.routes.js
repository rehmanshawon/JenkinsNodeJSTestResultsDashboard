import express from "express";
import { pool } from "../db/pool.js";
import { normalizeRun } from "../services/normalizeRun.js";
import { computeOverrideKey } from "../utils/overrideKey.js";
import { computeRunTags, withPipelineTags } from "../utils/runTags.js";

const router = express.Router();

/**
 * POST /api/testruns/ingest
 */
router.post("/ingest", async (req, res) => {
  try {
    // 1. Token validation
    const token = req.header("X-INGEST-TOKEN");
    if (!token || token !== process.env.INGEST_TOKEN) {
      return res.status(401).json({ ok: false, error: "Invalid token" });
    }

    const {
      build_number,
      vm_name,
      overall_result,
      pipeline_name,
      branch_name,
      run_timestamp,
      tests,
      parameters,
      metadata,
    } = req.body;

    const norm = normalizeRun({ pipeline_name, parameters, metadata, vm_name });

    if (!norm.ingest) {
      return res.json({ ok: true, skipped: true, reason: norm.reason });
    }

    const { component, run_type, version, wps_version } = norm;
    const runTags = computeRunTags({ component, run_type, parameters, vm_name });
    const pipeline_name_db = withPipelineTags(pipeline_name, runTags);

    // 2. Basic validation
    if (
      !component ||
      !run_type ||
      !version ||
      !vm_name ||
      !overall_result ||
      !run_timestamp ||
      !Array.isArray(tests)
    ) {
      return res
        .status(400)
        .json({ ok: false, error: "Missing required fields" });
    }

    const conn = await pool.getConnection();
    try {
      await conn.beginTransaction();

      // 3. Re-run override logic using exact parameter-set override key
      const override_key = computeOverrideKey({
        pipeline_name,
        parameters,
        metadata,
        vm_name,
      });

      // Gold WPS: keep ONLY latest version (N) across gold wps runs
      if (component === "gold" && run_type === "wpsgold") {
        await conn.execute(
          `
          UPDATE test_runs
          SET superseded = 1
          WHERE component = 'gold'
            AND run_type = 'wpsgold'
            AND superseded = 0
          `,
        );
      } else {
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
      }

      // 4. Insert test run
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

      // 5. Insert test cases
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
    res.status(500).json({ ok: false, error: "Ingestion failed" });
  }
});

export default router;
