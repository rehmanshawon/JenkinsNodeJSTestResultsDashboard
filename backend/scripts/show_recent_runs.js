import mysql from "mysql2/promise";
import dotenv from "dotenv";
import path from "path";

dotenv.config({ path: path.resolve(process.cwd(), ".env") });

async function run() {
  const conn = await mysql.createPool({
    host: process.env.DB_HOST,
    port: Number(process.env.DB_PORT || 3306),
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME,
  });

  const [rows] = await conn.query(
    `SELECT id, component, run_type, version, vm_name, build_number, override_key, superseded, run_timestamp
     FROM test_runs
     ORDER BY id DESC
     LIMIT 20`,
  );

  console.table(rows);
  await conn.end();
}

run().catch((e) => {
  console.error(e);
  process.exit(1);
});
