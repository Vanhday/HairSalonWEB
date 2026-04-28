import { Router } from "express";
import reviewController from "../controllers/review.controller.js";
import { authenticateMiddleware } from "../middlewares/auth.js";

const router = Router();

// Public route to get reviews
router.get("/", reviewController.getReviews);

// Protected route to create a review (requires login)
router.post("/", authenticateMiddleware, ...reviewController.createReview);

export default router;
