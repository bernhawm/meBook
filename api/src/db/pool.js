import pkg from "pg";
const { Pool } = pkg;

export const pool = new Pool({
  host: process.env.DB_HOST || "postgres",
  port: 5432,
  user: "bookapp",
  password: "bookapp_password",
  database: "bookapp_db"
});
