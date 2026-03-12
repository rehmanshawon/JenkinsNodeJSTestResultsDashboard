# Deliverables Manifest

Date: 2026-02-26

## Code Deliverables

1. Backend ingestion and parsing
- `backend/src/routes/upload.routes.js`
- `backend/src/routes/ingest.routes.js`
- `backend/src/services/normalizeRun.js`
- `backend/src/utils/overrideKey.js`

2. UI APIs and drill-down flow
- `backend/src/routes/ui.routes.js`
- `backend/src/routes/versions.routes.js`
- `backend/src/routes/manual.routes.js`
- `backend/src/routes/manualExcel.routes.js`

3. Jobs and scheduling
- `backend/src/jobs/cleanupOldData.js`
- `backend/src/jobs/confluenceWeeklyBackup.js`
- `backend/src/services/confluence.service.js`
- `backend/src/app.js`

4. Database migration
- `backend/scripts/run_migration.js`
- `backend/db/migrations/001_add_override_key.sql`
- `backend/db/migrations/002_add_wps_version.sql`

5. Frontend pages (cleaned and updated flow)
- `frontend/index.html`
- `frontend/neo_versions.html`
- `frontend/gold_versions.html`
- `frontend/version_overview.html`
- `frontend/sdk_vms.html`
- `frontend/sdk_tests.html`
- `frontend/wps_versions.html`
- `frontend/wps_arch.html`
- `frontend/wps_vms.html`
- `frontend/wps_tests.html`
- `frontend/manual_upload.html`
- `frontend/manual_vms.html`
- `frontend/manual_tests.html`
- `frontend/assets/js/common.js`

6. Jenkins integration samples
- `backend/samples/jenkins_neo_upload.bat`
- `backend/samples/jenkins_goldfinch_upload.bat`
- `backend/samples/jenkins_wps_upload.bat`
- `backend/samples/jenkins_wps_arm_upload.bat`
- `backend/samples/jenkins_wpsgoldfinch_upload.bat`
- `backend/samples/jenkins_post_upload_unix.sh`
- `backend/samples/jenkins_post_upload_windows.bat`

## Documentation Deliverables

1. Jenkins integration and parameters
- `docs/jenkins_integration.md`

2. Deployment and persistence
- `docs/deploy_instructions.md`

3. Confluence backup
- `docs/CONFLUENCE_BACKUP.md`

4. Final validation report
- `docs/final_validation_report.md`

## Open External Dependency

Confluence live verification requires real values from project owner/admin for:
- `CONFLUENCE_BASE_URL`
- `CONFLUENCE_SPACE_KEY`
- `CONFLUENCE_PARENT_PAGE_ID`
- `CONFLUENCE_USER_EMAIL`
- `CONFLUENCE_API_TOKEN`
