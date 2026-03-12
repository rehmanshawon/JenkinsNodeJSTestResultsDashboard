import mysql from "mysql2/promise";
import dotenv from "dotenv";
import path from "path";

dotenv.config({ path: path.resolve(process.cwd(), ".env") });

async function run() {
  const conn = await mysql.createConnection({
    host: process.env.DB_HOST,
    port: Number(process.env.DB_PORT || 3306),
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME,
  });

  const oldDate = "2024-01-01 00:00:00";
  const [res] = await conn.execute(
    `INSERT INTO test_runs (component, run_type, version, vm_name, overall_result, run_timestamp, superseded, pipeline_name)
     VALUES (?, ?, ?, ?, ?, ?, 0, ?)`,
    ["neo", "sdk", "0.0.0-old", "old-vm", "PASS", oldDate, "manual-insert"],
  );

  console.log("Inserted old run id=", res.insertId);
  await conn.end();
}

run().catch((e) => {
  console.error(e);
  process.exit(1);
});
