/**
 * normalizeRun
 * Takes raw Jenkins payload and decides:
 * - whether to ingest
 * - final component
 * - final run_type
 * - normalized version
 */

export function normalizeRun(raw) {
  const {
    pipeline_name,
    parameters = {},
    metadata = {},
    vm_name = "",
  } = raw;
  const pipeline = String(pipeline_name || "").toLowerCase();
  const readParam = (...keys) => {
    for (const k of keys) {
      if (parameters[k] !== undefined && parameters[k] !== null) {
        return parameters[k];
      }
    }
    return "";
  };
  const toBool = (value) => {
    const s = String(value || "").trim().toLowerCase();
    return ["1", "true", "yes", "y", "on"].includes(s);
  };

  const compileType = String(readParam("compileType", "compiletype")).toLowerCase();
  const configRun = String(readParam("configRun", "configrun")).toLowerCase();
  const vm = String(vm_name || readParam("Platforms", "platforms", "platform") || "")
    .trim()
    .toUpperCase();

  let component = null;
  let run_type = null;
  let version = null;
  let wps_version = null;
  const sdkComponentHint = String(metadata.sdk_component || "").trim().toLowerCase();

  const normalizeSemVerLike = (value) => {
    const text = String(value || "").trim().replace(/,/g, ".");
    if (!/^\d+(?:\.\d+)+$/.test(text)) return text || null;
    const parts = text.split(".");
    // Neo/Gold SDK version format requirement: 26.1.315 -> 26.1.0.315
    if (parts.length === 3) {
      return `${parts[0]}.${parts[1]}.0.${parts[2]}`;
    }
    return text;
  };

  // ---------- SDK ----------
  if (pipeline.includes("neo")) {
    component = "neo";
  }
  if (pipeline.includes("gold") || pipeline.includes("mfesec")) {
    component = "gold";
  }
  if (!component) {
    if (sdkComponentHint === "neo") component = "neo";
    if (sdkComponentHint === "mfesec" || sdkComponentHint === "sec") component = "gold";
  }

  // SDK detection
  const isSdkRelease = compileType === "release" || configRun === "release";
  const isGoldKasanDebug =
    pipeline.includes("gold") &&
    compileType === "debug" &&
    (vm === "24H2_KASAN" || vm.endsWith("_24H2_KASAN") || vm.includes("24H2_KASAN"));
  const isNeoArmEcRelease =
    pipeline.includes("neo") && compileType === "ecrelease" && vm === "WINARM";
  const isNeoDebugAsan =
    component === "neo" &&
    compileType === "debug" &&
    toBool(readParam("enable_ASAN", "enable_asan", "asan"));

  if (isSdkRelease || isGoldKasanDebug || isNeoArmEcRelease || isNeoDebugAsan) {
    const branch =
      parameters.branch ||
      parameters.branch_name ||
      parameters.git_branch;

    if (!branch?.startsWith("release/")) {
      return { ingest: false, reason: "Non-release branch" };
    }

    run_type = "sdk";

    // SDK version must already be parsed by Jenkins
    version = normalizeSemVerLike(metadata.sdk_version);
    if (!version) {
      return { ingest: false, reason: "Missing sdk_version" };
    }
  }

  // ---------- WPS ----------
  if (pipeline.includes("wps")) {
    // Neo WPS
    if (!pipeline.includes("gold")) {
      component = "neo";
      run_type = pipeline.includes("arm") ? "wps_arm" : "wps";

      const rebootSelected =
        parameters.dataupdate_reboot ||
        parameters.datupdate_reboot;
      if (!rebootSelected) {
        return { ingest: false, reason: "Reboot flag not set" };
      }
    }

    // Gold WPS
    if (pipeline.includes("wpsgold")) {
      component = "gold";
      run_type = "wpsgold";
    }

    version = normalizeSemVerLike(metadata.parent_version);
    if (!version) {
      return { ingest: false, reason: "Missing parent_version" };
    }

    wps_version = String(metadata.wps_version || "").trim() || null;
    if (!wps_version) {
      return { ingest: false, reason: "Missing wps_version" };
    }
  }

  if (!component || !run_type || !version) {
    return { ingest: false, reason: "Unclassifiable run" };
  }

  return {
    ingest: true,
    component,
    run_type,
    version,
    wps_version,
  };
}
