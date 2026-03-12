# Final Validation Report

Date: 2026-02-26

## Completed and Verified

1. Backend health and DB connectivity
- Check: `GET /health`
- Result: `{"ok":true,"db":true,...}`

2. Jenkins ingestion (all pipeline families)
- Verified successful ingestion for:
  - `neo` SDK
  - `Goldfinch` SDK
  - `wps`
  - `Wps_arm`
  - `WPSGoldfinch`
- Re-run override behavior observed in `test_runs.superseded`.

3. WPS mapping and drill-down
- Implemented data model:
  - `test_runs.version` = parent Neo/Gold version
  - `test_runs.wps_version` = WPS package version
- UI flow verified:
  - `parent version -> WPS version -> x64/arm -> VM -> tests`

4. Manual Excel upload
- Upload completed successfully from UI.
- Data persisted to:
  - `test_runs` (`run_type='manual'`)
  - `test_cases`
  - `manual_metadata` (if comments exist)
- Dashboard manual flow verified.

5. 6-month retention policy
- Test method:
  - Inserted a synthetic run older than 6 months.
  - Executed cleanup job (`cleanupOldData`).
- Evidence:
  - `before_cleanup 1`
  - `[CLEANUP] Deleted 1 old test_runs`
  - `after_cleanup 0`

## Implemented in Code (Not Yet Fully Environment-Validated)

1. Confluence backup
- Per-run push and weekly backup job are implemented.
- Weekly schedule exists in app:
  - cleanup cron: daily at 02:00
  - confluence weekly cron: Sunday at 03:00 when enabled
- Current `.env` status in this environment:
  - `CONFLUENCE_ENABLED=true`
  - values are still placeholders for URL/space/page/email/token
- Conclusion: feature is implemented, but live verification is blocked until real Confluence values are provided by project owner/admin.

2. Persistent service runtime
- Deployment instructions already documented:
  - `docs/deploy_instructions.md` (PM2 + systemd)
- Current workstation status:
  - PM2 installed
  - backend process running under PM2 (`test-results-dashboard`)
  - startup persistence commands executed (`pm2 save`, `pm2 startup`)
- Conclusion: persistent runtime requirement is satisfied on this environment.

## Submission Notes

- Core product deliverables (ingestion, dashboard drill-down, manual upload, rerun override, retention policy) are complete and validated.
- Remaining actions are deployment/environment operations:
  1. Replace Confluence placeholder values with real production values and run one live backup verification.
