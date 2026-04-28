import db from "../database/index.js";
import { processRequestBody } from "zod-express-middleware";
import z from "zod";

const reviewSchema = z.object({
  branchId: z.number().int().optional(),
  serviceId: z.number().int().optional(),
  rating: z.number().int().min(1).max(5),
  content: z.string().optional(),
  story: z.string().optional(),
  imageUrl: z.string().optional(),
});

const createReview = [
  processRequestBody(reviewSchema),
  async (req, res) => {
    try {
      const { branchId, serviceId, rating, content, story, imageUrl } = req.body;
      const userId = req.user.id; // User must be authenticated

      const review = await db.review.create({
        data: {
          userId,
          branchId,
          serviceId,
          rating,
          content,
          story,
          imageUrl,
        },
        include: {
          user: {
            select: {
              fullName: true,
              avatarUrl: true,
            },
          },
          branch: {
            select: {
              name: true,
            },
          },
          service: {
            select: {
              serviceName: true,
            },
          },
        },
      });

      return res.status(201).json({
        success: true,
        data: review,
      });
    } catch (error) {
      console.error("Error creating review:", error);
      return res.status(500).json({
        success: false,
        message: "Failed to create review",
        error: error.message,
      });
    }
  },
];

const getReviews = async (req, res) => {
  try {
    const { branchId, serviceId, limit = 10, page = 1 } = req.query;

    const where = {};
    if (branchId) where.branchId = Number(branchId);
    if (serviceId) where.serviceId = Number(serviceId);

    const total = await db.review.count({ where });
    const reviews = await db.review.findMany({
      where,
      include: {
        user: {
          select: {
            fullName: true,
            avatarUrl: true,
          },
        },
        branch: {
          select: {
            name: true,
          },
        },
        service: {
          select: {
            serviceName: true,
          },
        },
      },
      orderBy: {
        createdAt: "desc",
      },
      take: Number(limit),
      skip: (Number(page) - 1) * Number(limit),
    });

    return res.status(200).json({
      success: true,
      data: reviews,
      meta: {
        total,
        page: Number(page),
        limit: Number(limit),
      },
    });
  } catch (error) {
    console.error("Error fetching reviews:", error);
    return res.status(500).json({
      success: false,
      message: "Failed to fetch reviews",
      error: error.message,
    });
  }
};

export default {
  createReview,
  getReviews,
};
