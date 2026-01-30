import { Router } from "express";
import { addBookToUser, listUserBooks } from "../controllers/userBooks.controller.js";

const router = Router();

router.post("/", addBookToUser);
router.get("/:userId", listUserBooks);

export default router;
