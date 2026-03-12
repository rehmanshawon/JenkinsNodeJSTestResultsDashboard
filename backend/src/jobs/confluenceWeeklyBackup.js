import { pool } from "../db/pool.js";
import { pushWeeklyBackupToConfluence } from "../services/confluence.service.js";

export async function runWeeklyConfluenceBackup() {
  const conn = await pool.getConnection();

  try {
    const [totalsRows] = await conn.query(
      `
      SELECT
        COUNT(*) AS total_runs,
        SUM(CASE WHEN overall_result = 'PASS' THEN 1 ELSE 0 END) AS pass_runs,
        SUM(CASE WHEN overall_result = 'FAIL' THEN 1 ELSE 0 END) AS fail_runs
      FROM test_runs
      WHERE run_timestamp >= DATE_SUB(NOW(), INTERVAL 7 DAY)
        AND superseded = 0
      `,
    );

    const [runs] = await conn.query(
      `
      SELECT component, run_type, version, vm_name, overall_result, run_timestamp
      FROM test_runs
      WHERE run_timestamp >= DATE_SUB(NOW(), INTERVAL 7 DAY)
        AND superseded = 0
      ORDER BY run_timestamp DESC
      `,
    );

    const end = new Date();
    const start = new Date(Date.now() - 7 * 24 * 60 * 60 * 1000);
    const rangeLabel = `${start.toISOString().slice(0, 10)} to ${end.toISOString().slice(0, 10)}`;

    await pushWeeklyBackupToConfluence({
      rangeLabel,
      totals: totalsRows[0] || { total_runs: 0, pass_runs: 0, fail_runs: 0 },
      runs,
    });

    console.log("[Confluence Weekly] Backup completed");
  } finally {
    conn.release();
  }
}
