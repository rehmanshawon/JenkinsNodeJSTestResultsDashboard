import { pool } from "./pool.js";

const TABLE_NAME = "test_runs";

async function tableExists(dbName, tableName) {
  const [rows] = await pool.query(
    `SELECT COUNT(*) AS cnt
     FROM information_schema.tables
     WHERE table_schema = ? AND table_name = ?`,
    [dbName, tableName],
  );
  return (rows?.[0]?.cnt || 0) > 0;
}

async function columnExists(dbName, tableName, columnName) {
  const [rows] = await pool.query(
    `SELECT COUNT(*) AS cnt
     FROM information_schema.columns
     WHERE table_schema = ? AND table_name = ? AND column_name = ?`,
    [dbName, tableName, columnName],
  );
  return (rows?.[0]?.cnt || 0) > 0;
}

async function indexExists(dbName, tableName, indexName) {
  const [rows] = await pool.query(
    `SELECT COUNT(*) AS cnt
     FROM information_schema.statistics
     WHERE table_schema = ? AND table_name = ? AND index_name = ?`,
    [dbName, tableName, indexName],
  );
  return (rows?.[0]?.cnt || 0) > 0;
}

export async function ensureSchema() {
  const dbName = process.env.DB_NAME;
  if (!dbName) throw new Error("DB_NAME is required in environment");

  const hasTestRuns = await tableExists(dbName, TABLE_NAME);
  if (!hasTestRuns) {
    throw new Error(
      "Base table 'test_runs' is missing. Run 'node scripts/run_migration.js' once before starting backend.",
    );
  }

  if (!(await columnExists(dbName, TABLE_NAME, "override_key"))) {
    console.log("[DB] Adding missing column test_runs.override_key");
    await pool.query(
      "ALTER TABLE test_runs ADD COLUMN override_key VARCHAR(128) NULL",
    );
  }

  if (!(await indexExists(dbName, TABLE_NAME, "idx_test_runs_override_key"))) {
    console.log("[DB] Adding missing index idx_test_runs_override_key");
    await pool.query(
      "CREATE INDEX idx_test_runs_override_key ON test_runs(override_key)",
    );
  }

  if (!(await columnExists(dbName, TABLE_NAME, "wps_version"))) {
    console.log("[DB] Adding missing column test_runs.wps_version");
    await pool.query("ALTER TABLE test_runs ADD COLUMN wps_version VARCHAR(64) NULL");
  }

  if (!(await indexExists(dbName, TABLE_NAME, "idx_test_runs_wps_lookup"))) {
    console.log("[DB] Adding missing index idx_test_runs_wps_lookup");
    await pool.query(
      "CREATE INDEX idx_test_runs_wps_lookup ON test_runs(component, run_type, version, wps_version, vm_name, superseded)",
    );
  }

  if (!(await columnExists(dbName, "test_cases", "category"))) {
    console.log("[DB] Adding missing column test_cases.category");
    await pool.query("ALTER TABLE test_cases ADD COLUMN category VARCHAR(255) NULL");
  }

  if (!(await columnExists(dbName, "test_cases", "skip_reason"))) {
    console.log("[DB] Adding missing column test_cases.skip_reason");
    await pool.query("ALTER TABLE test_cases ADD COLUMN skip_reason TEXT NULL");
  }
}
