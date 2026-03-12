Jenkins integration: send results to dashboard

You have two supported post-build approaches.

1) Upload `report.html` (recommended and aligned to boss requirement)
- Endpoint: `POST /api/testruns/upload`
- Script samples:
  - Windows batch: `backend/samples/jenkins_post_upload_windows.bat`
  - Unix shell: `backend/samples/jenkins_post_upload_unix.sh`
  - Pipeline-specific Windows batch:
    - `backend/samples/jenkins_neo_upload.bat`
    - `backend/samples/jenkins_goldfinch_upload.bat`
    - `backend/samples/jenkins_wps_upload.bat`
    - `backend/samples/jenkins_wps_arm_upload.bat`
    - `backend/samples/jenkins_wpsgoldfinch_upload.bat`

2) Send JSON payload directly (pipeline-specific batch scripts)
- Endpoint: `POST /api/testruns/ingest`

Pipeline mapping (exact names from boss mail):
- `neo` -> `backend/samples/jenkins_neo_upload.bat`
- `Goldfinch` -> `backend/samples/jenkins_goldfinch_upload.bat`
- `wps` -> `backend/samples/jenkins_wps_upload.bat`
- `Wps_arm` -> `backend/samples/jenkins_wps_arm_upload.bat`
- `wpsgoldfinch` -> `backend/samples/jenkins_wpsgoldfinch_upload.bat`

Exact Jenkins parameter names from boss + screenshots:
- `Goldfinch`: `Platforms`, `artifactory_url`, `configRun`, `compileType`, `branch`
- `neo`: `Platforms`, `artifactory_url`, `compileType`, `branch`
- Optional Neo tag params:
  - `enable_ASAN` -> UI tag `ASAN` (when `compileType=Release`)
  - `enable_appverifier` -> UI tag `APPVERIFIER` (when `compileType=Release`)
  - `compileType=ECRelease` with `Platforms=WINARM` -> UI tag `ECRELEASE`
- `wps`: `artifactory_url`, `Platforms`, `datupdate_reboot`
- `Wps_arm`: `artifactory_url`, `datupdate_reboot`
- `wpsgoldfinch`: `artifactory_url`, `Platforms`
- Optional WPS/Wps_arm tag params:
  - `datupdate_noreboot` -> UI tag `DATUPDATE_NOREBOOT`
  - `datupdate_scanning` -> UI tag `DATUPDATE_SCANNING`
- WPS parent mapping variables:
  - `wps` / `Wps_arm`: send `parent_version` (usually Jenkins custom field `version`)
  - `wpsgoldfinch`: send `parent_version` (usually Jenkins custom field `formattedVersion`)

Version source rules implemented:
- SDK list (`neo`/`gold`) uses parent version in `test_runs.version`
- WPS package version is stored separately in `test_runs.wps_version`
- WPS UI flow is `parent SDK version -> WPS versions -> arch -> VM -> tests`
- WPS package version is parsed from WPS `artifactory_url`

Notes:
- `INGEST_TOKEN` in Jenkins must match backend `.env`.
- Ingestion routes use `X-INGEST-TOKEN`; UI routes use admin auth.
- For Gold `24H2_KASAN` debug exception, send `compileType=Debug` explicitly in upload form-data.
- If job runs under Jenkins "Execute shell", use shell-style vars (`$compileType`) instead of Windows-style (`%compileType%`).
