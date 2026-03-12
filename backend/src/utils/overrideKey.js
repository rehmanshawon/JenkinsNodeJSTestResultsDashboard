import crypto from "crypto";

export function computeOverrideKey({
  pipeline_name,
  parameters = {},
  metadata = {},
  vm_name = "",
}) {
  // Create a deterministic string from pipeline name + sorted parameters + metadata + vm_name
  const parts = [];
  if (pipeline_name) parts.push(`pipeline:${pipeline_name}`);

  const paramKeys = Object.keys(parameters).sort();
  for (const k of paramKeys) {
    const v = parameters[k];
    parts.push(`param:${k}=${String(v)}`);
  }

  const metaKeys = Object.keys(metadata).sort();
  for (const k of metaKeys) {
    parts.push(`meta:${k}=${String(metadata[k])}`);
  }

  if (vm_name) parts.push(`vm:${vm_name}`);

  const keyStr = parts.join("|");
  return crypto.createHash("sha256").update(keyStr).digest("hex");
}
