@echo off
setlocal

REM NEO SDK Jenkins batch -> POST /api/testruns/ingest
REM Exact Jenkins params seen in screenshot: compiletype, branch, artifactory_url

if "%DASHBOARD_BASE_URL%"=="" set DASHBOARD_BASE_URL=http://192.25.48.36:3000
if "%DASHBOARD_API_PATH%"=="" set DASHBOARD_API_PATH=/api/testruns/ingest
if "%DASHBOARD_URL%"=="" set DASHBOARD_URL=%DASHBOARD_BASE_URL%%DASHBOARD_API_PATH%
if "%INGEST_TOKEN%"=="" set INGEST_TOKEN=ChangeMeToARandomLongToken

if "%PIPELINE_NAME%"=="" set PIPELINE_NAME=neo
if "%BUILD_NUM%"=="" set BUILD_NUM=%BUILD_NUMBER%
if "%VM_NAME%"=="" set VM_NAME=WIN11
if "%OVERALL_RESULT%"=="" set OVERALL_RESULT=PASS

if "%COMPILE_TYPE%"=="" set COMPILE_TYPE=%compiletype%
if "%COMPILE_TYPE%"=="" set COMPILE_TYPE=%compileType%
if "%COMPILE_TYPE%"=="" set COMPILE_TYPE=%configRun%
if "%BRANCH_NAME%"=="" set BRANCH_NAME=%branch%
if "%ARTIFACTORY_URL%"=="" set ARTIFACTORY_URL=%artifactory_url%
if "%SDK_VERSION%"=="" set SDK_VERSION=%sdk_version%

if "%RUN_TS%"=="" (
  for /f %%i in ('powershell -NoProfile -Command "(Get-Date).ToString(\"yyyy-MM-dd HH:mm:ss\")"') do set RUN_TS=%%i
)

powershell -NoProfile -Command ^
  "$sdkVersion = $env:SDK_VERSION;" ^
  "if (-not $sdkVersion -and $env:ARTIFACTORY_URL -match '(neo|mfesec)_(\d+\.\d+)_li_(\d+)_SDK') { $sdkVersion = \"$($Matches[2]).$($Matches[3])\" }" ^
  "if (-not $sdkVersion) { $sdkVersion = '26.1.0.315' }" ^
  "$payload = [ordered]@{" ^
  "  pipeline_name = $env:PIPELINE_NAME;" ^
  "  build_number = $env:BUILD_NUM;" ^
  "  vm_name = $env:VM_NAME;" ^
  "  overall_result = $env:OVERALL_RESULT;" ^
  "  run_timestamp = $env:RUN_TS;" ^
  "  parameters = @{ compileType=$env:COMPILE_TYPE; branch=$env:BRANCH_NAME; artifactory_url=$env:ARTIFACTORY_URL };" ^
  "  metadata = @{ sdk_version=$sdkVersion };" ^
  "  tests = @(@{name='Install Test'; result='PASS'}, @{name='Login Test'; result='PASS'}, @{name='Scan Test'; result=$env:OVERALL_RESULT})" ^
  "};" ^
  "$payload | ConvertTo-Json -Depth 6 | Set-Content -Encoding UTF8 ingest_payload_neo_sdk.json"

curl -sS -X POST "%DASHBOARD_URL%" -H "X-INGEST-TOKEN: %INGEST_TOKEN%" -H "Content-Type: application/json" --data-binary "@ingest_payload_neo_sdk.json"
