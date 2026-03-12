(function () {
  function resolveApiBase() {
    const override = window.localStorage.getItem("api_base_override");
    if (override) return override;

    if (window.location.protocol === "http:" || window.location.protocol === "https:") {
      const host = window.location.hostname;
      const port = window.location.port || (window.location.protocol === "https:" ? "443" : "80");

      // Common on-prem setup: frontend served on :808x, backend on :3000 (same host/IP).
      // Avoid overriding for typical reverse-proxy ports (80/443) where /api is same-origin.
      if (port !== "3000" && port !== "80" && port !== "443") {
        return window.location.protocol + "//" + host + ":3000";
      }

      return window.location.origin;
    }

    return "http://localhost:3000";
  }

  function getStoredCreds() {
    return {
      user: sessionStorage.getItem("admin_user") || "",
      pass: sessionStorage.getItem("admin_pass") || "",
      token: sessionStorage.getItem("admin_token") || "",
    };
  }

  function setStoredCreds(user, pass, token) {
    if (typeof user === "string") sessionStorage.setItem("admin_user", user);
    if (typeof pass === "string") sessionStorage.setItem("admin_pass", pass);
    if (typeof token === "string") sessionStorage.setItem("admin_token", token);
  }

  function clearStoredCreds() {
    sessionStorage.removeItem("admin_user");
    sessionStorage.removeItem("admin_pass");
    sessionStorage.removeItem("admin_token");
  }

  function hasStoredCreds() {
    const { user, pass, token } = getStoredCreds();
    return Boolean((user && pass) || token);
  }

  function promptForCreds() {
    const existing = getStoredCreds();
    const user = window.prompt("Admin username", existing.user || "admin");
    if (user === null) return false;

    const pass = window.prompt("Admin password", existing.pass || "");
    if (pass === null) return false;

    setStoredCreds(user, pass, existing.token);
    return true;
  }

  function buildAuthHeaders() {
    const { user, pass, token } = getStoredCreds();
    const headers = {};

    if (user && pass) {
      headers.Authorization = "Basic " + btoa(user + ":" + pass);
      return headers;
    }

    if (token) {
      headers["X-ADMIN-TOKEN"] = token;
    }

    return headers;
  }

  async function apiRequest(path, options, retryOn401) {
    const reqOptions = options || {};
    reqOptions.headers = Object.assign({}, reqOptions.headers || {}, buildAuthHeaders());

    const response = await fetch(API_BASE + path, reqOptions);

    if (response.status === 401 && retryOn401) {
      const provided = promptForCreds();
      if (provided) {
        return apiRequest(path, options, false);
      }
    }

    return response;
  }

  async function apiGet(path, params) {
    const search = new URLSearchParams(params || {});
    const endpoint = search.toString() ? path + "?" + search.toString() : path;
    const res = await apiRequest(endpoint, { method: "GET" }, true);
    const body = await res.json().catch(function () {
      return { ok: false, error: "Invalid JSON response" };
    });

    if (!res.ok) {
      throw new Error(body.error || "Request failed");
    }

    return body;
  }

  async function apiPostJson(path, payload) {
    const res = await apiRequest(
      path,
      {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload || {}),
      },
      true,
    );

    const body = await res.json().catch(function () {
      return { ok: false, error: "Invalid JSON response" };
    });

    if (!res.ok) {
      throw new Error(body.error || "Request failed");
    }

    return body;
  }

  async function apiPostForm(path, formData) {
    const res = await apiRequest(
      path,
      {
        method: "POST",
        body: formData,
      },
      true,
    );

    const body = await res.json().catch(function () {
      return { ok: false, error: "Invalid JSON response" };
    });

    if (!res.ok) {
      throw new Error(body.error || "Request failed");
    }

    return body;
  }

  function statusBadge(result) {
    const normalized = String(result || "").toUpperCase();
    const cls = normalized === "PASS"
      ? "status-pass"
      : normalized === "FAIL"
        ? "status-fail"
        : normalized === "SKIP"
          ? "status-skip"
          : "status-unknown";
    return '<span class="status-pill ' + cls + '">' + (normalized || "N/A") + "</span>";
  }

  function formatVersion(version) {
    const text = String(version || "").trim();
    if (!/^\d+(\.\d+)+$/.test(text)) return text;
    const parts = text.split(".");
    return parts.length === 3 ? parts[0] + "." + parts[1] + ".0." + parts[2] : text;
  }

  function attachAuthControls() {
    const setBtn = document.getElementById("setCredsBtn");
    if (setBtn && !document.getElementById("logoutBtn")) {
      const logoutBtn = document.createElement("button");
      logoutBtn.id = "logoutBtn";
      logoutBtn.className = "btn btn-outline-danger btn-sm ms-1";
      logoutBtn.textContent = "Logout";
      logoutBtn.style.display = hasStoredCreds() ? "" : "none";
      setBtn.insertAdjacentElement("afterend", logoutBtn);
      if (!setBtn.dataset.boundCredPrompt) {
        setBtn.dataset.boundCredPrompt = "1";
        setBtn.addEventListener("click", function () {
          if (promptForCreds()) {
            logoutBtn.style.display = "";
          }
        });
      }
      logoutBtn.addEventListener("click", function () {
        clearStoredCreds();
        logoutBtn.style.display = "none";
      });
      return;
    }

    if (setBtn || document.getElementById("authControls")) return;
    const header = document.querySelector(".page-header");
    if (!header) return;

    const wrap = document.createElement("div");
    wrap.id = "authControls";
    wrap.className = "mt-2 d-flex gap-2 justify-content-end";
    wrap.innerHTML = '' +
      '<button type="button" id="inlineSetCredsBtn" class="btn btn-outline-secondary btn-sm">Set Admin Credentials</button>' +
      '<button type="button" id="inlineLogoutBtn" class="btn btn-outline-danger btn-sm">Logout</button>';
    header.appendChild(wrap);

    const inlineSet = document.getElementById("inlineSetCredsBtn");
    const inlineLogout = document.getElementById("inlineLogoutBtn");
    inlineLogout.style.display = hasStoredCreds() ? "" : "none";

    inlineSet.addEventListener("click", function () {
      if (promptForCreds()) {
        inlineLogout.style.display = "";
      }
    });
    inlineLogout.addEventListener("click", function () {
      clearStoredCreds();
      inlineLogout.style.display = "none";
    });
  }

  function escapeHtml(text) {
    return String(text || "")
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/\"/g, "&quot;")
      .replace(/'/g, "&#039;");
  }

  window.API_BASE = resolveApiBase();
  window.apiGet = apiGet;
  window.apiPostJson = apiPostJson;
  window.apiPostForm = apiPostForm;
  window.statusBadge = statusBadge;
  window.escapeHtml = escapeHtml;
  window.promptForAdminCredentials = promptForCreds;
  window.clearAdminCredentials = clearStoredCreds;
  window.formatVersion = formatVersion;
  attachAuthControls();
})();
