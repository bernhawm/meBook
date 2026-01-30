import { pool } from "../db/pool.js";

export const createBook = async (req, res) => {
  const { title, description, page_count } = req.body;

  const result = await pool.query(
    `
    INSERT INTO books (title, description, page_count)
    VALUES ($1, $2, $3)
    RETURNING *
    `,
    [title, description, page_count]
  );

  res.status(201).json(result.rows[0]);
};

export const listBooks = async (_req, res) => {
  const result = await pool.query("SELECT * FROM books");
  res.json(result.rows);
};
