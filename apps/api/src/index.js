import dotenv from "dotenv";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
dotenv.config({ path: path.resolve(__dirname, "../../../.env") });
dotenv.config();

const { default: Fastify } = await import("fastify");
const { default: cors } = await import("@fastify/cors");
const { pool, checkDb } = await import("./db.js");
const { findRoutes, nearestStop, searchStops } = await import("./routes.js");

const port = Number(process.env.PORT || 3000);
const host = process.env.HOST || "0.0.0.0";

const app = Fastify({ logger: true });

await app.register(cors, {
  origin: process.env.CORS_ORIGIN || true,
});

app.get("/health", async () => {
  const db = await checkDb();
  return {
    ok: true,
    service: "jaibouge-api",
    db,
  };
});

app.get("/", async () => ({
  name: "JaiBougé API",
  version: "0.3.0",
  endpoints: {
    health: "GET /health",
    near: "GET /stops/near?lat=&lng=",
    search: "GET /stops/search?q=",
    routes: "POST /routes { lat, lng, destination? , destLat?, destLng? }",
  },
}));

app.get("/stops/search", async (request, reply) => {
  try {
    const q = String(request.query.q || "");
    const stops = await searchStops(pool, q, { limit: 8 });
    return { query: q, stops };
  } catch (err) {
    reply.code(err.statusCode || 500);
    return { error: err.message };
  }
});

app.get("/stops/near", async (request, reply) => {
  try {
    const lat = Number(request.query.lat);
    const lng = Number(request.query.lng);
    if (Number.isNaN(lat) || Number.isNaN(lng)) {
      reply.code(400);
      return { error: "lat et lng requis" };
    }
    const stop = await nearestStop(pool, lng, lat);
    return { stop };
  } catch (err) {
    reply.code(err.statusCode || 500);
    return { error: err.message };
  }
});

app.post("/routes", async (request, reply) => {
  try {
    const body = request.body || {};
    const lat = Number(body.lat);
    const lng = Number(body.lng);
    const destination = body.destination;
    const destLat =
      body.destLat != null && body.destLat !== ""
        ? Number(body.destLat)
        : undefined;
    const destLng =
      body.destLng != null && body.destLng !== ""
        ? Number(body.destLng)
        : undefined;
    const result = await findRoutes(pool, {
      lat,
      lng,
      destination,
      destLat,
      destLng,
    });
    return result;
  } catch (err) {
    const code = err.statusCode || 500;
    reply.code(code);
    return { error: err.message };
  }
});

try {
  await app.listen({ port, host });
} catch (err) {
  app.log.error(err);
  await pool?.end().catch(() => {});
  process.exit(1);
}
