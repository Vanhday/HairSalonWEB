import { authenticateMiddleware } from "../middlewares/auth.js";
import authService, {
	loginSchema,
	registerSchema,
} from "../services/auth.service.js";
import { processRequestBody } from "zod-express-middleware";
import { PrismaClient } from "../database/generated/index.js";
import tokenService from "../services/token.service.js";

const prisma = new PrismaClient();

const registerUser = [
	processRequestBody(registerSchema),
	async (req, res) => {
		return res.status(201).json(await authService.registerUser(req.body));
	},
];

const loginUser = [
	processRequestBody(loginSchema),
	async (req, res) => {
		return res.status(200).json(await authService.loginUser(req.body));
	},
];

const getCurrentUser = [
	authenticateMiddleware,
	async (req, res) => {
		try {
			const user = await prisma.user.findUnique({
				where: { id: req.user.id },
				select: {
					id: true,
					fullName: true,
					email: true,
					phone: true,
					role: true,
					gender: true,
					address: true,
					birthDate: true,
					CCCD: true,
					status: true,
					availabilityStatus: true,
					avatarUrl: true,
					createdAt: true,
				},
			});
			if (!user) {
				return res.status(404).json({ message: "User not found" });
			}
			return res.status(200).json(user);
		} catch (err) {
			return res.status(500).json({ message: err.message });
		}
	},
];

const updateProfile = [
	authenticateMiddleware,
	async (req, res) => {
		try {
			const userId = req.user.id;
			const { fullName, email, address, CCCD, gender, birthDate } = req.body;

			const data = {};
			if (fullName !== undefined) data.fullName = fullName;
			if (email !== undefined) data.email = email;
			if (address !== undefined) data.address = address;
			if (CCCD !== undefined) data.CCCD = CCCD;
			if (gender !== undefined) data.gender = gender;
			if (birthDate !== undefined) data.birthDate = birthDate ? new Date(birthDate) : null;

			const updated = await prisma.user.update({
				where: { id: userId },
				data,
				select: {
					id: true,
					fullName: true,
					email: true,
					phone: true,
					role: true,
					gender: true,
					address: true,
					birthDate: true,
					CCCD: true,
					status: true,
					availabilityStatus: true,
					avatarUrl: true,
					createdAt: true,
				},
			});

			// Issue new access token with updated info
			const newToken = tokenService.signAccessToken({
				id: updated.id,
				email: updated.email,
				role: updated.role,
				phone: updated.phone,
				fullName: updated.fullName,
			});

			return res.status(200).json({
				success: true,
				data: updated,
				accessToken: newToken,
			});
		} catch (err) {
			if (err.code === 'P2002') {
				return res.status(400).json({ message: "Email hoặc CCCD đã được sử dụng" });
			}
			return res.status(500).json({ message: err.message });
		}
	},
];

const isPhoneRegistered = [
	async (req, res) => {
		// from query params
		const { phone } = req.query;
		if (!phone)
			return res.status(400).json({ message: "Phone is required" });
		const isRegistered = await authService.isPhoneRegistered(phone);
		return res.status(200).json({ isRegistered });
	},
];

const isEmailRegistered = [
	async (req, res) => {
		const { email } = req.query;
		if (!email)
			return res.status(400).json({ message: "Email is required" });
		const isRegistered = await authService.isEmailRegistered(email);
		return res.status(200).json({ isRegistered });
	},
];

export default {
	registerUser,
	loginUser,
	getCurrentUser,
	updateProfile,
	isPhoneRegistered,
	isEmailRegistered,
};
