// ================== ENV & BASE URL ==================
// Backend base URL (can be overridden via .env)
export const BACKEND_BASE_URL =
  (process.env.REACT_APP_BACKEND_URL || "http://localhost:8080").replace(/\/$/, "");

// API base URL (used by axios)
export const API_BASE_URL = `${BACKEND_BASE_URL}/api`;

// ================== HELPERS ==================

export const resolveImageUrl = (pathOrUrl) => {
  if (!pathOrUrl) return "";

  // Already a full URL
  if (/^https?:\/\//i.test(pathOrUrl)) {
    return pathOrUrl;
  }

  // Ensure exactly one slash between base & path
  const cleanPath = pathOrUrl.startsWith("/")
    ? pathOrUrl
    : `/${pathOrUrl}`;

  return `${BACKEND_BASE_URL}${cleanPath}`;
};
