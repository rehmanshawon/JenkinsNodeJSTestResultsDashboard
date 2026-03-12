function toBool(value) {
  const s = String(value || "").trim().toLowerCase();
  return ["1", "true", "yes", "y", "on"].includes(s);
}

export function computeRunTags({ component, run_type, parameters = {}, vm_name = "" }) {
  const readParam = (...aliases) => {
    const normalized = aliases.map((a) => String(a).toLowerCase());
    for (const [key, value] of Object.entries(parameters || {})) {
      if (normalized.includes(String(key).toLowerCase())) {
        return value;
      }
    }
    return "";
  };

  const tags = new Set();
  const rt = String(run_type || "");

  if (rt === "wps" || rt === "wps_arm") {
    if (
      toBool(parameters.datupdate_noreboot) ||
      toBool(parameters.dataupdate_noreboot) ||
      toBool(parameters.DATUPDATE_NOREBOOT) ||
      toBool(parameters.DATAUPDATE_NOREBOOT)
    ) {
      tags.add("DATUPDATE_NOREBOOT");
    }
    if (
      toBool(parameters.datupdate_scanning) ||
      toBool(parameters.dataupdate_scanning) ||
      toBool(parameters.DATUPDATE_SCANNING) ||
      toBool(parameters.DATAUPDATE_SCANNING)
    ) {
      tags.add("DATUPDATE_SCANNING");
    }
    return Array.from(tags);
  }

  if (String(component) !== "neo" || rt !== "sdk") {
    return [];
  }

  const compileType = String(readParam("compileType", "compiletype", "configRun", "configrun"))
    .trim()
    .toLowerCase();
  const vm = String(vm_name || readParam("Platforms", "platforms", "platform"))
    .trim()
    .toUpperCase();

  if (toBool(readParam("enable_ASAN", "enable_asan", "asan"))) {
    tags.add("ASAN");
  }
  if (toBool(readParam("enable_appverifier", "enable_AppVerifier", "appverifier"))) {
    tags.add("APPVERIFIER");
  }

  if (compileType === "ecrelease" && vm === "WINARM") {
    tags.add("ECRELEASE");
  }

  return Array.from(tags);
}

export function withPipelineTags(pipelineName, tags) {
  const clean = String(pipelineName || "")
    .replace(/\s*\[tags:[^\]]*\]\s*$/i, "")
    .trim();

  if (!Array.isArray(tags) || tags.length === 0) {
    return clean || null;
  }

  const suffix = `[tags:${tags.join("|")}]`;
  return clean ? `${clean} ${suffix}` : suffix;
}

export function extractPipelineTags(pipelineName) {
  const s = String(pipelineName || "");
  const m = s.match(/\[tags:([^\]]+)\]/i);
  if (!m || !m[1]) return [];
  return m[1]
    .split("|")
    .map((x) => x.trim().toUpperCase())
    .filter(Boolean);
}
