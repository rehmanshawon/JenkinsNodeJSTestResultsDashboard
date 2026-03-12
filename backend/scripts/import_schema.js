import fs from "fs/promises";
import path from "path";
import dotenv from "dotenv";
import mysql from "mysql2/promise";

dotenv.config({ path: path.resolve(process.cwd(), ".env") });

async function run() {
  const sqlPath = path.resolve(
    process.cwd(),
    "..",
    "docs",
    "test_results_dashboard.sql",
  );
  console.log("Reading SQL file:", sqlPath);
  const sql = await fs.readFile(sqlPath, "utf8");

  const connection = await mysql.createConnection({
    host: process.env.DB_HOST || "127.0.0.1",
    port: Number(process.env.DB_PORT || 3306),
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    multipleStatements: true,
  });

  try {
    // Create database if not exists
    const dbName = process.env.DB_NAME || "test_results_dashboard";
    console.log("Ensuring database exists:", dbName);
    await connection.query(`CREATE DATABASE IF NOT EXISTS \`${dbName}\`;`);
    await connection.query(`USE \`${dbName}\`;`);

    console.log("Starting import (this may take a while)...");
    await connection.query(sql);
    console.log("Import completed successfully");
  } catch (err) {
    console.error("Import failed:", err.message || err);
    process.exitCode = 1;
  } finally {
    await connection.end();
  }
}

run();
