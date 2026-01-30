import { pool } from "../db/pool.js";

export const createUser = async (req, res) => {
  const { username, email, password_hash } = req.body;

  const result = await pool.query(
    `
    INSERT INTO users (username, email, password_hash)
    VALUES ($1, $2, $3)
    RETURNING user_id, username, email
    `,
    [username, email, password_hash]
  );

  res.status(201).json(result.rows[0]);
};

export const getUser = async (req, res) => {
  const { id } = req.params;

  const result = await pool.query(
    "SELECT user_id, username, email FROM users WHERE user_id = $1",
    [id]
  );

  res.json(result.rows[0]);
};
