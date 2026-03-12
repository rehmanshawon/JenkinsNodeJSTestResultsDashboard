import path from "path";
import fs from "fs/promises";
import dotenv from "dotenv";
import mysql from "mysql2/promise";

dotenv.config({ path: path.resolve(process.cwd(), ".env") });

async function run() {
  const dbName = process.env.DB_NAME || "test_results_dashboard";
  const sqlPath = path.resolve(
    process.cwd(),
    "..",
    "docs",
    "test_results_dashboard.sql",
  );
  let connection;

  try {
    connection = await mysql.createConnection({
      host: process.env.DB_HOST || "127.0.0.1",
      port: Number(process.env.DB_PORT || 3306),
      user: process.env.DB_USER,
      password: process.env.DB_PASSWORD,
      multipleStatements: true,
    });

    await connection.query(`CREATE DATABASE IF NOT EXISTS \`${dbName}\`;`);
    await connection.query(`USE \`${dbName}\`;`);

    console.log("Running migrations: add missing columns/indexes");

    // If base schema is missing, import it first.
    const [tableRows] = await connection.query(
      `SELECT COUNT(*) AS cnt
       FROM information_schema.tables
       WHERE table_schema = ? AND table_name = 'test_runs'`,
      [dbName],
    );

    if ((tableRows?.[0]?.cnt || 0) === 0) {
      console.log("Base schema missing. Importing docs/test_results_dashboard.sql...");
      const sql = await fs.readFile(sqlPath, "utf8");
      await connection.query(sql);
      console.log("Base schema import completed");
    }

    // Add column if not exists by checking information_schema
    const [colRows] = await connection.query(
      `SELECT COUNT(*) AS cnt FROM information_schema.columns WHERE table_schema = ? AND table_name = 'test_runs' AND column_name = 'override_key'`,
      [dbName],
    );

    if ((colRows?.[0]?.cnt || 0) === 0) {
      console.log("Adding column override_key to test_runs");
      await connection.query(
        `ALTER TABLE test_runs ADD COLUMN override_key VARCHAR(128) NULL`,
      );
    } else {
      console.log("Column override_key already exists");
    }

    // Create index only if it doesn't exist
    const [idxRows] = await connection.query(
      `SELECT COUNT(*) AS cnt FROM information_schema.statistics WHERE table_schema = ? AND table_name = 'test_runs' AND index_name = 'idx_test_runs_override_key'`,
      [dbName],
    );

    if ((idxRows?.[0]?.cnt || 0) === 0) {
      console.log("Creating index idx_test_runs_override_key");
      await connection.query(
        `CREATE INDEX idx_test_runs_override_key ON test_runs(override_key)`,
      );
    } else {
      console.log("Index idx_test_runs_override_key already exists");
    }

    const [wpsColRows] = await connection.query(
      `SELECT COUNT(*) AS cnt FROM information_schema.columns WHERE table_schema = ? AND table_name = 'test_runs' AND column_name = 'wps_version'`,
      [dbName],
    );

    if ((wpsColRows?.[0]?.cnt || 0) === 0) {
      console.log("Adding column wps_version to test_runs");
      await connection.query(
        `ALTER TABLE test_runs ADD COLUMN wps_version VARCHAR(64) NULL`,
      );
    } else {
      console.log("Column wps_version already exists");
    }

    const [wpsIdxRows] = await connection.query(
      `SELECT COUNT(*) AS cnt FROM information_schema.statistics WHERE table_schema = ? AND table_name = 'test_runs' AND index_name = 'idx_test_runs_wps_lookup'`,
      [dbName],
    );

    if ((wpsIdxRows?.[0]?.cnt || 0) === 0) {
      console.log("Creating index idx_test_runs_wps_lookup");
      await connection.query(
        `CREATE INDEX idx_test_runs_wps_lookup ON test_runs(component, run_type, version, wps_version, vm_name, superseded)`,
      );
    } else {
      console.log("Index idx_test_runs_wps_lookup already exists");
    }

    // One-time historical normalization:
    // Convert 3-part numeric versions (x.y.z) -> 4-part (x.y.0.z)
    // Keeps existing 4-part versions untouched and is safe to rerun.
    const [[beforeNorm]] = await connection.query(
      `
      SELECT COUNT(*) AS cnt
      FROM test_runs
      WHERE version REGEXP '^[0-9]+\\.[0-9]+\\.[0-9]+$'
      `,
    );

    if ((beforeNorm?.cnt || 0) > 0) {
      console.log(`Normalizing ${beforeNorm.cnt} test_runs.version row(s) from x.y.z -> x.y.0.z`);
      const [normRes] = await connection.query(
        `
        UPDATE test_runs
        SET version = CONCAT(SUBSTRING_INDEX(version, '.', 2), '.0.', SUBSTRING_INDEX(version, '.', -1))
        WHERE version REGEXP '^[0-9]+\\.[0-9]+\\.[0-9]+$'
        `,
      );
      console.log(`Normalized rows: ${normRes.affectedRows || 0}`);
    } else {
      console.log("No 3-part versions found to normalize");
    }

    console.log("Migration applied successfully");
  } catch (err) {
    console.error("Migration failed:", err.message || err);
    process.exit(1);
  } finally {
    if (connection) await connection.end();
  }
}

run();
