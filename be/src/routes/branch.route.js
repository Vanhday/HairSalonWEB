import { Router } from "express";
import branchController from "../controllers/branch.controller.js";
import { authenticateMiddleware } from "../middlewares/auth.js";
import tokenService from "../services/token.service.js";

const router = Router();

// Gắn user vào req nếu có token hợp lệ, không bắt buộc
function optionalAuth(req, res, next) {
  const header = req.headers['authorization'];
  if (!header) return next();
  const token = header.startsWith('Bearer ') ? header.slice(7) : header;
  try {
    req.user = tokenService.verifyAccessToken(token);
  } catch {
    // token không hợp lệ — bỏ qua, tiếp tục như anonymous
  }
  next();
}

// Public routes (với optional auth để admin có thể xem tất cả chi nhánh)
router.get("/", optionalAuth, branchController.getBranches);
router.get("/:id", branchController.getBranchById);

// Protected routes
router.post(
  "/", 
  authenticateMiddleware,  branchController.createBranch
); // Create branch

router.put(
  "/:id", 
  authenticateMiddleware, 
  branchController.updateBranch
); // Update branch

router.delete(
  "/:id", 
  authenticateMiddleware,
  branchController.deleteBranch
); // Delete branch (admin only)

export default router;
