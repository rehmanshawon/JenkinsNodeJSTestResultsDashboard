@echo off
setlocal

REM Pipeline Goldfinch -> upload report.html with exact Jenkins params
if "%DASHBOARD_BASE_URL%"=="" set DASHBOARD_BASE_URL=http://192.25.48.36:3000
if "%DASHBOARD_API_PATH%"=="" set DASHBOARD_API_PATH=/api/testruns/upload
if "%DASHBOARD_URL%"=="" set DASHBOARD_URL=%DASHBOARD_BASE_URL%%DASHBOARD_API_PATH%
if "%INGEST_TOKEN%"=="" set INGEST_TOKEN=ChangeMeToARandomLongToken
if "%REPORT_PATH%"=="" set REPORT_PATH=%WORKSPACE%\report.html

if not exist "%REPORT_PATH%" (
  echo [ERROR] report.html not found: %REPORT_PATH%
  exit /b 1
)

curl -sS -X POST "%DASHBOARD_URL%" ^
  -H "X-INGEST-TOKEN: %INGEST_TOKEN%" ^
  -F "report=@%REPORT_PATH%;type=text/html" ^
  -F "pipeline_name=Goldfinch" ^
  -F "configRun=%configRun%" ^
  -F "compileType=%compileType%" ^
  -F "artifactory_url=%artifactory_url%" ^
  -F "branch=%branch%" ^
  -F "vm_name=%Platforms%"
