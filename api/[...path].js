
import axios from "axios";

const BASE = "https://moviezone.web.id";
const CREATOR = "IzzXd";
const ORIGINAL_CHANNEL = "https://whatsapp.com/channel/0029VbDyL6d9RZAh3JjEM325";
const DEVELOPER = "CihuyOnly";
const DEVELOPER_CHANNEL = "https://t.me/aboutmecihuy";

const allowed = new Set([
  "home", "hero", "trending", "popular", "top-rated",
  "latest", "upcoming", "search", "detail", "episodes", "genres"
]);

function send(res, status, payload) {
  return res.status(status).json({
    creator: CREATOR,
    originalChannel: ORIGINAL_CHANNEL,
    developer: DEVELOPER,
    developerChannel: DEVELOPER_CHANNEL,
    ...payload
  });
}

function getPathParts(req) {
  let parts = req.query?.path;

  if (typeof parts === "string") {
    parts = [parts];
  }

  if (Array.isArray(parts) && parts.length) {
    return parts.filter(Boolean).map(String);
  }

  const pathname = new URL(req.url, "https://localhost").pathname;
  return pathname
    .replace(/^\/api\/?/, "")
    .split("/")
    .filter(Boolean)
    .map(decodeURIComponent);
}

export default async function handler(req, res) {
  res.setHeader("Access-Control-Allow-Origin", "*");
  res.setHeader("Access-Control-Allow-Methods", "GET, OPTIONS");
  res.setHeader("Access-Control-Allow-Headers", "Content-Type");

  if (req.method === "OPTIONS") {
    return res.status(204).end();
  }

  if (req.method !== "GET") {
    return send(res, 405, {
      status: false,
      error: "Method tidak didukung"
    });
  }

  const parts = getPathParts(req);
  const action = String(parts[0] || "").toLowerCase();

  if (!allowed.has(action)) {
    return send(res, 404, {
      status: false,
      error: "Endpoint tidak ditemukan",
      requestedPath: parts
    });
  }

  const params = { ...req.query };
  delete params.path;

  Object.keys(params).forEach(key => {
    if (Array.isArray(params[key])) {
      params[key] = params[key][0];
    }
  });

  let endpoint;

  if (action === "home") {
    return send(res, 501, {
      status: false,
      error: "Endpoint home gabungan belum tersedia. Gunakan trending, popular, top-rated, latest, dan upcoming."
    });
  }

  if (action === "detail" || action === "episodes") {
    const slug = parts.slice(1).join("/") || params.slug;

    if (!slug) {
      return send(res, 400, {
        status: false,
        error: "Parameter slug wajib diisi"
      });
    }

    endpoint = `/api/movies/${action}/${slug
      .split("/")
      .map(encodeURIComponent)
      .join("/")}`;

    delete params.slug;
  } else if (action === "genres") {
    return send(res, 200, {
      status: true,
      genres: [
        { key: "action", label: "Action", id: 28 },
        { key: "drama", label: "Drama", id: 18 },
        { key: "horror", label: "Horror", id: 27 },
        { key: "comedy", label: "Comedy", id: 35 },
        { key: "thriller", label: "Thriller", id: 53 },
        { key: "romance", label: "Romance", id: 10749 },
        { key: "sci-fi", label: "Sci-Fi", id: 878 },
        { key: "animation", label: "Animation", id: 16 },
        { key: "fantasy", label: "Fantasy", id: 14 }
      ]
    });
  } else {
    endpoint = `/api/movies/${action}`;
  }

  try {
    const response = await axios.get(`${BASE}${endpoint}`, {
      params,
      timeout: 18000,
      headers: {
        Accept: "application/json",
        "User-Agent": "MovieZoneApp/1.0",
        Referer: `${BASE}/`
      },
      validateStatus: () => true
    });

    if (response.status !== 200) {
      return send(res, 502, {
        status: false,
        error: `Sumber MovieZone merespons HTTP ${response.status}.`
      });
    }

    return send(res, 200, {
      status: true,
      data: response.data
    });

  } catch (error) {
    return send(res, 502, {
      status: false,
      error: error.code === "ECONNABORTED"
        ? "Koneksi ke sumber MovieZone timeout."
        : error.message || "Gagal menghubungi sumber MovieZone."
    });
  }
}
