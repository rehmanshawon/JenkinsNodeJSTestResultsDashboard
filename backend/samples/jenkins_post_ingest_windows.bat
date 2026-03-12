@echo off
setlocal EnableDelayedExpansion

REM Jenkins post-build sample for /api/testruns/ingest
REM Works in "Execute Windows batch command"

if "%DASHBOARD_BASE_URL%"=="" set DASHBOARD_BASE_URL=http://192.25.48.36:3000
if "%DASHBOARD_API_PATH%"=="" set DASHBOARD_API_PATH=/api/testruns/ingest
if "%DASHBOARD_URL%"=="" set DASHBOARD_URL=%DASHBOARD_BASE_URL%%DASHBOARD_API_PATH%
if "%INGEST_TOKEN%"=="" set INGEST_TOKEN=ChangeMeToARandomLongToken

REM Map Jenkins/env params to expected payload names
if "%PIPELINE_NAME%"=="" set PIPELINE_NAME=%JOB_NAME%
if "%BUILD_NUM%"=="" set BUILD_NUM=%BUILD_NUMBER%
if "%VM_NAME%"=="" set VM_NAME=Win11x64-25H2
if "%OVERALL_RESULT%"=="" set OVERALL_RESULT=PASS

if "%COMPILE_TYPE%"=="" set COMPILE_TYPE=%compileType%
if "%CONFIG_RUN%"=="" set CONFIG_RUN=%configRun%
if "%BRANCH_NAME%"=="" set BRANCH_NAME=%branch%
if "%DATAUPDATE_REBOOT%"=="" set DATAUPDATE_REBOOT=%dataupdate_reboot%

if "%SDK_VERSION%"=="" set SDK_VERSION=26.1.0.315
if "%WPS_VERSION%"=="" set WPS_VERSION=

if "%RUN_TS%"=="" (
  for /f %%i in ('powershell -NoProfile -Command "(Get-Date).ToString(\"yyyy-MM-dd HH:mm:ss\")"') do set RUN_TS=%%i
)

powershell -NoProfile -Command ^
  "$payload = [ordered]@{" ^
  "  pipeline_name = $env:PIPELINE_NAME;" ^
  "  build_number  = $env:BUILD_NUM;" ^
  "  vm_name       = $env:VM_NAME;" ^
  "  overall_result= $env:OVERALL_RESULT;" ^
  "  run_timestamp = $env:RUN_TS;" ^
  "  parameters    = @{" ^
  "    compileType      = $env:COMPILE_TYPE;" ^
  "    configRun        = $env:CONFIG_RUN;" ^
  "    branch           = $env:BRANCH_NAME;" ^
  "    dataupdate_reboot= $env:DATAUPDATE_REBOOT" ^
  "  };" ^
  "  metadata      = @{" ^
  "    sdk_version = $env:SDK_VERSION;" ^
  "    wps_version = $env:WPS_VERSION" ^
  "  };" ^
  "  tests         = @(" ^
  "    @{name='Install Test'; result='PASS'}," ^
  "    @{name='Login Test'; result='PASS'}," ^
  "    @{name='Scan Test'; result=$env:OVERALL_RESULT}" ^
  "  )" ^
  "};" ^
  "$payload | ConvertTo-Json -Depth 6 | Set-Content -Encoding UTF8 ingest_payload.json"

curl -sS -X POST "%DASHBOARD_URL%" ^
  -H "X-INGEST-TOKEN: %INGEST_TOKEN%" ^
  -H "Content-Type: application/json" ^
  --data-binary "@ingest_payload.json"

if errorlevel 1 (
  echo [ERROR] Failed to post ingest payload.
  exit /b 1
)

echo [OK] Ingest payload posted.
exit /b 0
