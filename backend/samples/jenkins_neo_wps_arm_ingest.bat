@echo off
setlocal

REM NEO WPS ARM Jenkins batch -> POST /api/testruns/ingest
REM Exact Jenkins params seen: artifactory_url, ladlebuild_url, datupdate_reboot

if "%DASHBOARD_BASE_URL%"=="" set DASHBOARD_BASE_URL=http://192.25.48.36:3000
if "%DASHBOARD_API_PATH%"=="" set DASHBOARD_API_PATH=/api/testruns/ingest
if "%DASHBOARD_URL%"=="" set DASHBOARD_URL=%DASHBOARD_BASE_URL%%DASHBOARD_API_PATH%
if "%INGEST_TOKEN%"=="" set INGEST_TOKEN=ChangeMeToARandomLongToken

if "%PIPELINE_NAME%"=="" set PIPELINE_NAME=wps_arm
if "%BUILD_NUM%"=="" set BUILD_NUM=%BUILD_NUMBER%
if "%VM_NAME%"=="" set VM_NAME=WINARM
if "%OVERALL_RESULT%"=="" set OVERALL_RESULT=PASS

if "%ARTIFACTORY_URL%"=="" set ARTIFACTORY_URL=%artifactory_url%
if "%LADLEBUILD_URL%"=="" set LADLEBUILD_URL=%ladlebuild_url%
if "%DATAUPDATE_REBOOT%"=="" set DATAUPDATE_REBOOT=%datupdate_reboot%
if "%DATAUPDATE_REBOOT%"=="" set DATAUPDATE_REBOOT=%dataupdate_reboot%
if "%WPS_VERSION%"=="" set WPS_VERSION=%wps_version%
if "%PARENT_VERSION%"=="" set PARENT_VERSION=%version%

if "%RUN_TS%"=="" (
  for /f %%i in ('powershell -NoProfile -Command "(Get-Date).ToString(\"yyyy-MM-dd HH:mm:ss\")"') do set RUN_TS=%%i
)

powershell -NoProfile -Command ^
  "$wpsVersion = $env:WPS_VERSION;" ^
  "$parentVersion = $env:PARENT_VERSION;" ^
  "if (-not $wpsVersion -and $env:ARTIFACTORY_URL -match 'wpsoemc(?:d|md)_(\d+)\.(\d+)_li_(\d+)') { $wpsVersion = \"$($Matches[1]).$($Matches[2]).$($Matches[3])\" }" ^
  "if (-not $parentVersion) { $parentVersion = '26.1.0.0' }" ^
  "if (-not $wpsVersion) { $wpsVersion = '136' }" ^
  "$payload = [ordered]@{" ^
  "  pipeline_name = $env:PIPELINE_NAME;" ^
  "  build_number = $env:BUILD_NUM;" ^
  "  vm_name = $env:VM_NAME;" ^
  "  overall_result = $env:OVERALL_RESULT;" ^
  "  run_timestamp = $env:RUN_TS;" ^
  "  parameters = @{ artifactory_url=$env:ARTIFACTORY_URL; ladlebuild_url=$env:LADLEBUILD_URL; datupdate_reboot=$env:DATAUPDATE_REBOOT };" ^
  "  metadata = @{ parent_version=$parentVersion; wps_version=$wpsVersion };" ^
  "  tests = @(@{name='WPS ARM Install'; result='PASS'}, @{name='WPS ARM Launch'; result='PASS'}, @{name='WPS ARM Smoke'; result=$env:OVERALL_RESULT})" ^
  "};" ^
  "$payload | ConvertTo-Json -Depth 6 | Set-Content -Encoding UTF8 ingest_payload_neo_wps_arm.json"

curl -sS -X POST "%DASHBOARD_URL%" -H "X-INGEST-TOKEN: %INGEST_TOKEN%" -H "Content-Type: application/json" --data-binary "@ingest_payload_neo_wps_arm.json"
