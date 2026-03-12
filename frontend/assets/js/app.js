const API_BASE =
  window.API_BASE ||
  window.localStorage.getItem("api_base_override") ||
  ((window.location.protocol === "http:" || window.location.protocol === "https:") &&
  (window.location.hostname === "localhost" ||
    window.location.hostname === "127.0.0.1" ||
    window.location.hostname === "::1") &&
  window.location.port !== "3000"
    ? window.location.protocol + "//" + window.location.hostname + ":3000"
    : (window.location.protocol === "http:" || window.location.protocol === "https:")
      ? window.location.origin
      : "http://localhost:3000");

function qs(name) {
  return new URLSearchParams(window.location.search).get(name);
}

function badge(result) {
  const normalized = String(result || "").toUpperCase();
  if (normalized === "PASS") return '<span class="status-pill status-pass">PASS</span>';
  if (normalized === "FAIL") return '<span class="status-pill status-fail">FAIL</span>';
  return '<span class="status-pill status-unknown">N/A</span>';
}

function renderPaging(current, total) {
  let html = '<nav><ul class="pagination">';
  for (let i = 1; i <= total; i += 1) {
    html +=
      '<li class="page-item ' +
      (i === current ? "active" : "") +
      '"><a class="page-link" href="?page=' +
      i +
      '">' +
      i +
      "</a></li>";
  }
  html += "</ul></nav>";
  return html;
}
