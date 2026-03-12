@echo off
setlocal

REM Pipeline Wps_arm -> upload report.html with exact Jenkins params
REM Parent Neo version is required for dashboard grouping.
REM Prefer Jenkins custom field variable `version`; fallback to PARENT_VERSION.
if "%DASHBOARD_BASE_URL%"=="" set DASHBOARD_BASE_URL=http://192.25.48.36:3000
if "%DASHBOARD_API_PATH%"=="" set DASHBOARD_API_PATH=/api/testruns/upload
if "%DASHBOARD_URL%"=="" set DASHBOARD_URL=%DASHBOARD_BASE_URL%%DASHBOARD_API_PATH%
if "%INGEST_TOKEN%"=="" set INGEST_TOKEN=ChangeMeToARandomLongToken
if "%REPORT_PATH%"=="" set REPORT_PATH=%WORKSPACE%\report.html
if "%PARENT_VERSION%"=="" set PARENT_VERSION=%version%

if not exist "%REPORT_PATH%" (
  echo [ERROR] report.html not found: %REPORT_PATH%
  exit /b 1
)

curl -sS -X POST "%DASHBOARD_URL%" ^
  -H "X-INGEST-TOKEN: %INGEST_TOKEN%" ^
  -F "report=@%REPORT_PATH%;type=text/html" ^
  -F "pipeline_name=Wps_arm" ^
  -F "artifactory_url=%artifactory_url%" ^
  -F "datupdate_reboot=%datupdate_reboot%" ^
  -F "datupdate_noreboot=%datupdate_noreboot%" ^
  -F "datupdate_scanning=%datupdate_scanning%" ^
  -F "parent_version=%PARENT_VERSION%" ^
  -F "vm_name=WINARM"
