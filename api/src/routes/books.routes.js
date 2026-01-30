import { Router } from "express";
import { createBook, listBooks } from "../controllers/books.controller.js";

const router = Router();

router.post("/", createBook);
router.get("/", listBooks);

export default router;
