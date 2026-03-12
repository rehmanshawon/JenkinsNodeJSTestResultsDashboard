function isConfluenceEnabled() {
  return String(process.env.CONFLUENCE_ENABLED || "false").toLowerCase() === "true";
}

function assertConfigured() {
  const required = [
    "CONFLUENCE_BASE_URL",
    "CONFLUENCE_SPACE_KEY",
    "CONFLUENCE_PARENT_PAGE_ID",
    "CONFLUENCE_USER_EMAIL",
    "CONFLUENCE_API_TOKEN",
  ];

  for (const key of required) {
    if (!process.env[key]) {
      throw new Error(`Missing Confluence config: ${key}`);
    }
  }
}

function getHeaders() {
  return {
    Authorization:
      "Basic " +
      Buffer.from(
        `${process.env.CONFLUENCE_USER_EMAIL}:${process.env.CONFLUENCE_API_TOKEN}`,
      ).toString("base64"),
    "Content-Type": "application/json",
  };
}

function apiBase() {
  return `${process.env.CONFLUENCE_BASE_URL}/rest/api/content`;
}

async function requestJson(url, options) {
  const res = await fetch(url, options);
  const body = await res.json().catch(() => ({}));
  if (!res.ok) {
    throw new Error(`Confluence API ${res.status}: ${JSON.stringify(body)}`);
  }
  return body;
}

async function getPageDetails(pageId) {
  return requestJson(`${apiBase()}/${pageId}?expand=body.storage,version`, {
    method: "GET",
    headers: getHeaders(),
  });
}

async function findOrCreatePage(title, initialBody) {
  const searchUrl =
    `${apiBase()}?spaceKey=${process.env.CONFLUENCE_SPACE_KEY}` +
    `&title=${encodeURIComponent(title)}`;

  const search = await requestJson(searchUrl, {
    method: "GET",
    headers: getHeaders(),
  });

  if (search.results && search.results.length > 0) {
    return getPageDetails(search.results[0].id);
  }

  const created = await requestJson(apiBase(), {
    method: "POST",
    headers: getHeaders(),
    body: JSON.stringify({
      type: "page",
      title,
      ancestors: [{ id: process.env.CONFLUENCE_PARENT_PAGE_ID }],
      space: { key: process.env.CONFLUENCE_SPACE_KEY },
      body: {
        storage: {
          value: initialBody,
          representation: "storage",
        },
      },
    }),
  });

  return getPageDetails(created.id);
}

async function updatePage(page, htmlBody) {
  await requestJson(`${apiBase()}/${page.id}`, {
    method: "PUT",
    headers: getHeaders(),
    body: JSON.stringify({
      id: page.id,
      type: "page",
      title: page.title,
      version: { number: Number(page.version.number) + 1 },
      body: {
        storage: {
          value: htmlBody,
          representation: "storage",
        },
      },
    }),
  });
}

function buildRunTable() {
  return `
<table>
  <thead>
    <tr>
      <th>Run Type</th>
      <th>VM</th>
      <th>Result</th>
      <th>Timestamp</th>
    </tr>
  </thead>
  <tbody>
  </tbody>
</table>
`;
}

function escapeHtml(text) {
  return String(text || "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/\"/g, "&quot;")
    .replace(/'/g, "&#039;");
}

export async function pushRunToConfluence(run) {
  if (!isConfluenceEnabled()) {
    console.log("[Confluence] Disabled");
    return;
  }

  assertConfigured();

  const title = `Test Results - ${String(run.component || "").toUpperCase()} ${run.version}`;
  const page = await findOrCreatePage(title, buildRunTable());

  const ts = run.timestamp || run.run_timestamp || new Date().toISOString();
  const newRow = `
<tr>
  <td>${escapeHtml(String(run.run_type || ""))}</td>
  <td>${escapeHtml(run.vm_name)}</td>
  <td>${escapeHtml(run.overall_result)}</td>
  <td>${escapeHtml(new Date(ts).toISOString())}</td>
</tr>
`;

  const currentBody = page.body?.storage?.value || buildRunTable();
  const updatedBody = currentBody.includes("</tbody>")
    ? currentBody.replace("</tbody>", `${newRow}</tbody>`)
    : `${currentBody}\n${newRow}`;

  await updatePage(page, updatedBody);
}

function buildWeeklyBody(rangeLabel, totals, runs) {
  const rows = runs
    .map((run) => {
      return `<tr>
  <td>${escapeHtml(run.component)}</td>
  <td>${escapeHtml(run.run_type)}</td>
  <td>${escapeHtml(run.version)}</td>
  <td>${escapeHtml(run.vm_name)}</td>
  <td>${escapeHtml(run.overall_result)}</td>
  <td>${escapeHtml(new Date(run.run_timestamp).toISOString())}</td>
</tr>`;
    })
    .join("\n");

  return `
<p><strong>Weekly Backup:</strong> ${escapeHtml(rangeLabel)}</p>
<p>Total runs: ${Number(totals.total_runs || 0)} | PASS: ${Number(totals.pass_runs || 0)} | FAIL: ${Number(totals.fail_runs || 0)}</p>
<table>
  <thead>
    <tr>
      <th>Component</th>
      <th>Run Type</th>
      <th>Version</th>
      <th>VM</th>
      <th>Result</th>
      <th>Timestamp</th>
    </tr>
  </thead>
  <tbody>
${rows}
  </tbody>
</table>
`;
}

export async function pushWeeklyBackupToConfluence({ rangeLabel, totals, runs }) {
  if (!isConfluenceEnabled()) {
    console.log("[Confluence] Disabled");
    return;
  }

  assertConfigured();

  const title = `Weekly Backup - ${rangeLabel}`;
  const body = buildWeeklyBody(rangeLabel, totals, runs);

  const page = await findOrCreatePage(title, body);
  await updatePage(page, body);
}
