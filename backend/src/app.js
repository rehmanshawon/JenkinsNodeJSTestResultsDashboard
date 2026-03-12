import express from "express";
import cors from "cors";
import helmet from "helmet";
import morgan from "morgan";
import dotenv from "dotenv";
import cron from "node-cron";

import { pool } from "./db/pool.js";
import { ensureSchema } from "./db/ensureSchema.js";

import ingestRoutes from "./routes/ingest.routes.js";
import manualRoutes from "./routes/manual.routes.js";
import manualExcelRoutes from "./routes/manualExcel.routes.js";
import versionsRoutes from "./routes/versions.routes.js";
import uiRoutes from "./routes/ui.routes.js";
import { adminAuth } from "./middleware/auth.js";
import uploadRoutes from "./routes/upload.routes.js";

import { cleanupOldData } from "./jobs/cleanupOldData.js";
import { runWeeklyConfluenceBackup } from "./jobs/confluenceWeeklyBackup.js";

dotenv.config();

const app = express();

/* =======================
   Global Middlewares
======================= */
app.use(helmet());
app.use(cors());
app.use(express.json({ limit: "10mb" }));
app.use(morgan("dev"));

/* =======================
   API Routes
======================= */
app.use("/api/testruns", ingestRoutes);
app.use("/api/testruns", uploadRoutes);
app.use("/api/manual", manualRoutes);
app.use("/api/manual", manualExcelRoutes);
app.use("/api", adminAuth, versionsRoutes);
app.use("/api", adminAuth, uiRoutes); // protected UI/API endpoints for internal access

/* =======================
   Health Check
======================= */
app.get("/health", async (req, res) => {
  try {
    const [rows] = await pool.query("SELECT 1 AS ok");
    res.json({
      ok: true,
      db: rows?.[0]?.ok === 1,
      time: new Date().toISOString(),
    });
  } catch (e) {
    res.status(500).json({
      ok: false,
      error: "DB check failed",
      details: String(e?.message || e),
    });
  }
});

/* =======================
   Background Jobs
======================= */
cron.schedule("0 2 * * *", async () => {
  console.log("[CRON] Running cleanup job");
  try {
    await cleanupOldData();
    console.log("[CRON] Cleanup completed");
  } catch (err) {
    console.error("[CRON] Cleanup failed:", err);
  }
});

if (String(process.env.CONFLUENCE_WEEKLY_ENABLED || "false").toLowerCase() === "true") {
  cron.schedule("0 3 * * 0", async () => {
    console.log("[CRON] Running weekly Confluence backup");
    try {
      await runWeeklyConfluenceBackup();
      console.log("[CRON] Weekly Confluence backup completed");
    } catch (err) {
      console.error("[CRON] Weekly Confluence backup failed:", err);
    }
  });
}

/* =======================
   Start Server
======================= */
const port = Number(process.env.PORT || 3000);

async function start() {
  try {
    await ensureSchema();
    app.listen(port, () => {
      console.log(`Backend listening on port ${port}`);
    });
  } catch (err) {
    console.error("[DB] Startup schema check failed:", err?.message || err);
    process.exit(1);
  }
}

start();
