import { pool } from "../db/pool.js";

/**
 * Deletes test runs older than 6 months.
 * Child records are deleted automatically via FK.
 */
export async function cleanupOldData() {
  const conn = await pool.getConnection();
  try {
    const [result] = await conn.execute(
      `
      DELETE FROM test_runs
      WHERE run_timestamp < DATE_SUB(NOW(), INTERVAL 6 MONTH)
      `
    );

    console.log(
      `[CLEANUP] Deleted ${result.affectedRows} old test_runs`
    );
  } catch (err) {
    console.error("[CLEANUP] Failed:", err);
  } finally {
    conn.release();
  }
}
