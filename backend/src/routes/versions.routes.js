import express from "express";
import { pool } from "../db/pool.js";

const router = express.Router();

/**
 * GET /api/versions?component=neo|gold
 * Top-level SDK versions list
 */
router.get("/versions", async (req, res) => {
  try {
    const component = (req.query.component || "").toLowerCase();

    if (!["neo", "gold"].includes(component)) {
      return res.status(400).json({
        ok: false,
        error: "Invalid component"
      });
    }

    const runTypes = component === "gold"
      ? ["sdk", "wpsgold", "manual"]
      : ["sdk", "wps", "wps_arm", "manual"];

    const [rows] = await pool.query(
      `
      WITH run_status AS (
        SELECT
          tr.id,
          CASE
            WHEN tr.version IS NULL THEN NULL
            WHEN (LENGTH(tr.version) - LENGTH(REPLACE(tr.version, '.', ''))) = 2
              THEN CONCAT(SUBSTRING_INDEX(tr.version, '.', 2), '.0.', SUBSTRING_INDEX(tr.version, '.', -1))
            ELSE tr.version
          END AS version_normalized,
          CASE
            WHEN SUM(CASE WHEN tc.test_result = 'FAIL' THEN 1 ELSE 0 END) > 0 THEN 'FAIL'
            ELSE tr.overall_result
          END AS effective_overall_result
        FROM test_runs tr
        LEFT JOIN test_cases tc ON tc.test_run_id = tr.id
        WHERE tr.component = ?
          AND tr.run_type IN (?)
          AND tr.superseded = 0
        GROUP BY tr.id, version_normalized, tr.overall_result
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
      `,
      [component, runTypes]
    );

    res.json({
      ok: true,
      data: rows
    });
  } catch (err) {
    console.error("❌ /api/versions error:", err);
    res.status(500).json({
      ok: false,
      error: "Failed to load versions"
    });
  }
});

export default router;
