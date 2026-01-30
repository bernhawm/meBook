import { pool } from "../db/pool.js";

export const addBookToUser = async (req, res) => {
  const { user_id, book_id, status } = req.body;

  const result = await pool.query(
    `
    INSERT INTO user_books (user_id, book_id, status)
    VALUES ($1, $2, $3)
    RETURNING *
    `,
    [user_id, book_id, status]
  );

  res.status(201).json(result.rows[0]);
};

export const listUserBooks = async (req, res) => {
  const { userId } = req.params;

  const result = await pool.query(
    `
    SELECT b.title, ub.status, ub.rating
    FROM user_books ub
    JOIN books b ON ub.book_id = b.book_id
    WHERE ub.user_id = $1
    `,
    [userId]
  );

  res.json(result.rows);
};
