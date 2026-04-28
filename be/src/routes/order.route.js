import express from 'express';
import { authenticateMiddleware, isAdmin } from '../middlewares/auth.js';
import {
  createOrder,
  getMyOrders,
  getOrderById,
  getAllOrders,
  updateOrderStatus,
  cancelOrder,
} from '../controllers/order.controller.js';

const router = express.Router();

// User routes
router.post('/', authenticateMiddleware, createOrder);
router.get('/my-orders', authenticateMiddleware, getMyOrders);
router.get('/:id', authenticateMiddleware, getOrderById);
router.patch('/:id/cancel', authenticateMiddleware, cancelOrder);

// Admin routes
router.get('/', authenticateMiddleware, isAdmin, getAllOrders);
router.patch('/:id/status', authenticateMiddleware, isAdmin, updateOrderStatus);

export default router;
