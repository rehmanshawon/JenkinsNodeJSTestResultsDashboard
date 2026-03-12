#!/usr/bin/env bash
set -euo pipefail

# Jenkins post-build sample for /api/testruns/upload
DASHBOARD_URL="${DASHBOARD_URL:-http://localhost:3000/api/testruns/upload}"
INGEST_TOKEN="${INGEST_TOKEN:-ChangeMeToARandomLongToken}"
REPORT_PATH="${REPORT_PATH:-${WORKSPACE:-.}/report.html}"

if [[ ! -f "${REPORT_PATH}" ]]; then
  echo "[ERROR] report.html not found: ${REPORT_PATH}"
  exit 1
fi

curl -sS -X POST "${DASHBOARD_URL}" \
  -H "X-INGEST-TOKEN: ${INGEST_TOKEN}" \
  -F "report=@${REPORT_PATH};type=text/html" \
  ${PIPELINE_NAME:+-F "pipeline_name=${PIPELINE_NAME}"} \
  ${CONFIG_RUN:+-F "configRun=${CONFIG_RUN}"} \
  ${COMPILE_TYPE:+-F "compileType=${COMPILE_TYPE}"} \
  ${BRANCH:+-F "branch=${BRANCH}"} \
  ${ARTIFACTORY_URL:+-F "artifactory_url=${ARTIFACTORY_URL}"} \
  ${VM_NAME:+-F "vm_name=${VM_NAME}"}

echo "[OK] report.html uploaded."
