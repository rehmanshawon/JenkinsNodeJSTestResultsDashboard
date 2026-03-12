import dotenv from "dotenv";
import crypto from "crypto";

dotenv.config();

function safeCompare(a, b) {
  try {
    const bufA = Buffer.from(String(a));
    const bufB = Buffer.from(String(b));
    return crypto.timingSafeEqual(bufA, bufB) && bufA.length === bufB.length;
  } catch (e) {
    return false;
  }
}

export function adminAuth(req, res, next) {
  // Support Basic Auth or header-based token
  const authHeader = req.headers.authorization;

  if (authHeader && authHeader.startsWith("Basic ")) {
    const b64 = authHeader.slice(6);
    const decoded = Buffer.from(b64, "base64").toString();
    const [user, pass] = decoded.split(":");
    if (
      safeCompare(user, process.env.ADMIN_USER) &&
      safeCompare(pass, process.env.ADMIN_PASS)
    ) {
      return next();
    }
  }

  // fallback to X-ADMIN-TOKEN header (simple)
  const token = req.header("X-ADMIN-TOKEN");
  if (token && safeCompare(token, process.env.ADMIN_PASS)) {
    return next();
  }

  res.setHeader("WWW-Authenticate", 'Basic realm="Admin Area"');
  return res.status(401).json({ ok: false, error: "Unauthorized" });
}
