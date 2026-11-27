import dotenv from "dotenv";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import pg from "pg";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(__dirname, "../../..");
dotenv.config({ path: path.join(root, ".env") });

if (!process.env.DATABASE_URL) {
  console.error("DATABASE_URL manquant");
  process.exit(1);
}

const pool = new pg.Pool({
  connectionString: process.env.DATABASE_URL,
  ssl: { rejectUnauthorized: false },
});

const files = [
  "001_postgis.sql",
  "002_schema_mvp.sql",
  "003_seed_demo.sql",
];

const sqlDir = path.resolve(__dirname, "../sql");

try {
  for (const file of files) {
    const sql = fs.readFileSync(path.join(sqlDir, file), "utf8");
    console.log("Applying", file, "...");
    await pool.query(sql);
    console.log("OK", file);
  }
  const check = await pool.query(
    "select count(*)::int as n from information_schema.tables where table_schema='public' and table_name='stops'"
  );
  console.log("stops_table:", check.rows[0].n === 1 ? "exists" : "MISSING");
  const rows = await pool.query("select count(*)::int as n from stops");
  console.log("stops_rows:", rows.rows[0].n);
} catch (err) {
  console.error("MIGRATE_FAIL:", err.message);
  process.exitCode = 1;
} finally {
  await pool.end();
}
