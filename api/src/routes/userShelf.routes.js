import { Router } from "express";
import { createUserShelf, getUserShelves } from "../controllers/userShelf.controller.js";

const router = Router();


router.post("/", createUserShelf);
router.get("/:id", getUserShelves);

export default router;