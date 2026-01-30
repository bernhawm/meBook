import { pool } from "../db/pool.js";


export const createUserShelf = async (req, res) => {
  const { user_id, name } = req.body;

  const result = await pool.query(
    `
    INSERT INTO shelves (user_id, name)
    VALUES ($1, $2)
    RETURNING *
    `,
    [user_id, name]
  );

  res.status(201).json(result.rows[0]);
};

export const getUserShelves = async (req, res) => {
  const { id } = req.params;
    
  const result = await pool.query(
    "SELECT user_id, shelf_id FROM shelves WHERE user_id = $1",
    [id]
  );

  res.json(result.rows[0]);
};
