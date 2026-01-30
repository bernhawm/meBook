import express from "express";
import cors from "cors";

import usersRoutes from "./routes/users.routes.js";
import booksRoutes from "./routes/books.routes.js";
import userBooksRoutes from "./routes/userBooks.routes.js";
import userShelfRoutes from "./routes/userShelf.routes.js";

const app = express();

app.use(cors());
app.use(express.json());

app.use("/api/users", usersRoutes);
app.use("/api/books", booksRoutes);
app.use("/api/user-books", userBooksRoutes);
app.use("/api/user-shelf", userShelfRoutes);

export default app;
