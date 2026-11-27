import pg from "pg";

const { Pool } = pg;

const connectionString = process.env.DATABASE_URL;

export const pool = connectionString
  ? new Pool({
      connectionString,
      ssl: connectionString.includes("sslmode=require")
        ? { rejectUnauthorized: false }
        : undefined,
    })
  : null;

export async function checkDb() {
  if (!pool) {
    return { connected: false, reason: "DATABASE_URL missing" };
  }
  try {
    const result = await pool.query(
      "select current_database() as db, version() as version"
    );
    return {
      connected: true,
      database: result.rows[0].db,
    };
  } catch (err) {
    return {
      connected: false,
      reason: err.message,
    };
  }
}
