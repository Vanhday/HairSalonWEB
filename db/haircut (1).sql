-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th4 20, 2026 lúc 05:00 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `haircut`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `booking`
--

CREATE TABLE `booking` (
  `id` int(11) NOT NULL,
  `customerId` int(11) NOT NULL,
  `employeeId` int(11) DEFAULT NULL,
  `appointmentDate` datetime(3) NOT NULL,
  `status` enum('pending','confirmed','cancelled','in_progress','completed','success') NOT NULL DEFAULT 'pending',
  `totalPrice` decimal(10,2) NOT NULL DEFAULT 0.00,
  `notes` text DEFAULT NULL,
  `createdAt` datetime(3) DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) DEFAULT NULL,
  `branchId` int(11) NOT NULL,
  `checkInTime` datetime(3) DEFAULT NULL,
  `checkOutTime` datetime(3) DEFAULT NULL,
  `estimatedDuration` int(11) NOT NULL DEFAULT 0,
  `promotionId` int(11) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL,
  `review` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `booking`
--

INSERT INTO `booking` (`id`, `customerId`, `employeeId`, `appointmentDate`, `status`, `totalPrice`, `notes`, `createdAt`, `updatedAt`, `branchId`, `checkInTime`, `checkOutTime`, `estimatedDuration`, `promotionId`, `rating`, `review`) VALUES
(80, 2, 31, '2026-04-10 10:20:00.000', 'completed', 399000.00, 'dsa', '2026-04-10 08:41:47.548', '2026-04-10 08:42:23.377', 3, NULL, NULL, 70, NULL, NULL, NULL),
(81, 2, 23, '2026-04-20 15:40:00.525', 'cancelled', 798000.00, NULL, '2026-04-20 14:27:46.659', '2026-04-20 14:27:52.849', 3, NULL, NULL, 140, NULL, NULL, NULL),
(82, 2, 23, '2026-04-20 16:00:00.255', 'pending', 399000.00, NULL, '2026-04-20 14:34:30.391', '2026-04-20 14:34:30.391', 3, NULL, NULL, 70, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `bookingservice`
--

CREATE TABLE `bookingservice` (
  `id` int(11) NOT NULL,
  `bookingId` int(11) NOT NULL,
  `serviceId` int(11) NOT NULL,
  `servicePrice` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `bookingservice`
--

INSERT INTO `bookingservice` (`id`, `bookingId`, `serviceId`, `servicePrice`) VALUES
(8, 80, 6, 399000.00),
(9, 81, 6, 399000.00),
(10, 81, 5, 399000.00),
(11, 82, 5, 399000.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `branch`
--

CREATE TABLE `branch` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `address` varchar(191) NOT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `imageUrl` varchar(500) DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `branch`
--

INSERT INTO `branch` (`id`, `name`, `address`, `phone`, `email`, `description`, `imageUrl`, `isActive`, `createdAt`, `updatedAt`) VALUES
(1, '30Shine Tô Hiến Thành', '193 Tô Hiến Thành, Phường 13, Quận 10', '0349097402', 'GiangUyen.Lam96@yahoo.com', 'Thích vá hóa nghỉ vàng. Mười ruộng là không. Đạp đỏ gió cái đang vẽ vá tui là hai.', 'https://loremflickr.com/352/845/business?lock=6497355389400873', 1, '2026-03-15 07:39:13.575', '2026-03-15 07:39:13.575'),
(2, '30Shine 3 Tháng 2', '300 Đường 3 Tháng 2, Phường 12, Quận 10', '0527587736', 'XuanAn_Mai24@gmail.com', 'Độc xanh tím thế thuê ờ. Á đâu núi nước năm chín sáu ba. Quần sáu ừ vá một ruộng anh khoảng đập may.', 'https://loremflickr.com/2627/108/business?lock=5336194185092705', 1, '2026-03-15 07:39:13.575', '2026-03-15 07:39:13.584'),
(3, '30Shine Lê Đại Hành', '405A Lê Đại Hành, Phường 11, Quận 11', '0994608495', 'XuanLam.Hoang22@yahoo.com', 'Ừ dép việc phá nha khâu hương chìm. Quần máy không thích leo ngọt á tô cửa nghỉ. Ác quần ờ.', 'https://loremflickr.com/3058/1618/business?lock=7747059823127691', 1, '2026-03-15 07:39:13.575', '2026-03-15 07:39:13.598'),
(4, '30Shine Nguyễn Ảnh Thủ', '36 Nguyễn Ảnh Thủ, Trung Mỹ Tây, Quận 12', '0709759151', 'MinhLy_To10@hotmail.com', 'Gì đánh tôi cửa. Quê mướn giết ngọt một mướn tàu. Vàng bè em bè thích gió.', 'https://loremflickr.com/2161/1445/business?lock=6330430868227971', 1, '2026-03-15 07:39:13.575', '2026-03-15 07:39:13.603'),
(5, '30Shine Phan Văn Hớn', '76 Phan Văn Hớn, Tân Thới Nhất, Quận 12', '0549036716', 'NhatQuoc_Tran70@yahoo.com', 'Bàn may đạp tàu biển biết tím em. Anh núi hai khoảng bạn khoan đồng. Bơi á ừ.', 'https://loremflickr.com/1250/1188/business?lock=8117359842007010', 1, '2026-02-28 23:05:18.295', '2026-03-15 07:39:13.608'),
(6, '30Shine Xô Viết Nghệ Tĩnh', '323 Xô Viết Nghệ Tĩnh, Phường 24, Quận Bình Thạnh', '0783429904', 'HoNam21@gmail.com', 'Quê phá vàng. Nhà hóa thích đá khoảng anh không. Nghỉ một khâu tủ.', 'https://loremflickr.com/1722/1076/business?lock=906501207464913', 1, '2026-03-15 07:39:13.575', '2026-03-15 07:39:13.613'),
(7, '30Shine Lê Quang Định', '359 Lê Quang Định, Phường 5, Quận Bình Thạnh', '0975645396', 'NgocTu28@hotmail.com', 'Thuê vẽ xuồng đánh áo là tím tôi yêu vẽ. Bè tui đâu giết đồng đập đỏ nha. Nước thuê giày thuyền cửa anh bảy biết leo độc.', 'https://loremflickr.com/1925/2498/business?lock=452826404327959', 1, '2026-03-15 07:39:13.575', '2026-03-15 07:39:13.618'),
(8, '30Shine Tỉnh Lộ 10', '730 Tỉnh Lộ 10, Bình Trị Đông, Quận Bình Tân', '0578955401', 'NgocThach_Lam82@hotmail.com', 'Thế thế bốn. Mướn áo bơi ừ thế đã xuồng mua chìm cửa. Vá lỗi con.', 'https://loremflickr.com/389/2892/business?lock=1242474089908870', 1, '2026-03-15 07:39:13.575', '2026-03-15 07:39:13.623'),
(9, '30Shine Trường Chinh', '150 Trường Chinh, Phường 12, Quận Tân Bình', '0778585736', 'TrongHung.Le70@hotmail.com', 'Mượn trời ờ chìm. Khâu tô cửa chìm đâu leo mượn trăng. Thôi mây bảy.', 'https://loremflickr.com/1204/1092/business?lock=8820697842148085', 1, '2026-03-15 07:39:13.575', '2026-03-15 07:39:13.628'),
(10, '30Shine Âu Cơ', '758 Âu Cơ, Phường 14, Quận Tân Bình', '0730918163', 'AiThi.Hoang84@yahoo.com', 'Đá yêu một tui xuồng. Leo nước hết mười tui nước anh. Thì vá con.', 'https://loremflickr.com/3822/2133/business?lock=3892382748723199', 1, '2026-03-15 07:39:13.575', '2026-03-15 07:39:13.633'),
(11, '30Shine Lê Văn Sỹ', '312 Lê Văn Sỹ, Phường 1, Quận Tân Bình', '0838951603', 'HongAnh_Vuong@yahoo.com', 'Nghỉ vàng một thuyền mướn mây được kim vá. Khoan anh tím đâu. Đập đánh tím mua quần.', 'https://loremflickr.com/829/2996/business?lock=5823156362331962', 1, '2026-03-15 07:39:13.575', '2026-03-15 07:39:13.638'),
(12, '30Shine Quang Trung', '1180 Quang Trung, Phường 8, Quận Gò Vấp', '0958489033', 'CongLuat65@yahoo.com', 'Vá thì tui hàng. Nha mây ba. Á ruộng vá hai chìm mua.', 'https://loremflickr.com/2217/3271/business?lock=5368238346716274', 1, '2026-03-12 07:43:45.000', '2026-03-15 07:39:13.643');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `branchemployee`
--

CREATE TABLE `branchemployee` (
  `id` int(11) NOT NULL,
  `branchId` int(11) NOT NULL,
  `employeeId` int(11) NOT NULL,
  `isMainBranch` tinyint(1) NOT NULL DEFAULT 0,
  `startDate` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `endDate` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `branchemployee`
--

INSERT INTO `branchemployee` (`id`, `branchId`, `employeeId`, `isMainBranch`, `startDate`, `endDate`) VALUES
(1, 1, 1, 1, '2026-03-15 07:39:13.575', NULL),
(2, 11, 22, 1, '2026-01-11 05:16:56.617', NULL),
(3, 3, 23, 1, '2026-03-15 07:39:13.575', NULL),
(4, 12, 24, 1, '2026-03-15 07:39:13.575', NULL),
(5, 2, 24, 0, '2026-03-15 07:39:13.575', NULL),
(6, 2, 25, 1, '2026-03-15 07:39:13.575', NULL),
(7, 8, 26, 1, '2026-03-15 07:39:13.575', NULL),
(8, 6, 26, 0, '2026-03-15 07:39:13.575', NULL),
(9, 2, 27, 1, '2026-02-08 20:29:30.633', NULL),
(10, 5, 28, 1, '2026-03-12 11:29:46.468', NULL),
(11, 7, 29, 1, '2026-03-15 07:39:13.575', NULL),
(12, 9, 29, 0, '2026-02-16 00:36:38.104', NULL),
(13, 6, 30, 1, '2026-01-12 04:11:42.551', NULL),
(14, 3, 31, 1, '2026-03-15 07:39:13.575', NULL),
(15, 7, 31, 0, '2026-03-15 07:39:13.575', NULL),
(16, 7, 32, 1, '2026-03-15 07:39:13.575', NULL),
(17, 4, 33, 1, '2026-03-15 07:39:13.575', NULL),
(18, 5, 34, 1, '2026-01-09 22:35:23.107', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `branchinventory`
--

CREATE TABLE `branchinventory` (
  `id` int(11) NOT NULL,
  `branchId` int(11) NOT NULL,
  `productId` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `minimumStock` int(11) NOT NULL DEFAULT 5,
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `branchservice`
--

CREATE TABLE `branchservice` (
  `id` int(11) NOT NULL,
  `branchId` int(11) NOT NULL,
  `serviceId` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cart`
--

CREATE TABLE `cart` (
  `id` varchar(191) NOT NULL,
  `userId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `cart`
--

INSERT INTO `cart` (`id`, `userId`, `createdAt`, `updatedAt`) VALUES
('cmmrgimc60001vr2wg9ok61lv', 1, '2026-03-15 07:52:30.870', '2026-03-15 07:52:30.870'),
('cmmrgkabm0003vr2wbufr99xf', 35, '2026-03-15 07:53:48.610', '2026-03-15 07:53:48.610'),
('cmmrgnx1e0005vr2wvt1jcrzh', 32, '2026-03-15 07:56:38.018', '2026-03-15 07:56:38.018'),
('cmmrgoksp0007vr2wnqg1ofdd', 22, '2026-03-15 07:57:08.810', '2026-03-15 07:57:08.810'),
('cmmrhcqrd0001vrhktln18to3', 20, '2026-03-15 08:15:56.281', '2026-03-15 08:15:56.281'),
('cmmrjca1c0005vrhky7nqjf5d', 4, '2026-03-15 09:11:33.841', '2026-03-15 09:11:33.841'),
('cmmrjlasn0007vrhkyoj5hquc', 2, '2026-03-15 09:18:34.727', '2026-03-15 09:18:34.727'),
('cmnsnuo0r0001vrx4zpad42ln', 23, '2026-04-10 08:45:18.745', '2026-04-10 08:45:18.745');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cartitem`
--

CREATE TABLE `cartitem` (
  `id` varchar(191) NOT NULL,
  `cartId` varchar(191) NOT NULL,
  `productId` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `cartitem`
--

INSERT INTO `cartitem` (`id`, `cartId`, `productId`, `quantity`, `createdAt`, `updatedAt`) VALUES
('cmnspfv360001vra040ckkvn0', 'cmmrjlasn0007vrhkyoj5hquc', 'c48e9161-ec1c-4503-b4e1-efcfb582b8e8', 1, '2026-04-10 09:29:47.299', '2026-04-10 09:29:47.299');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `expense`
--

CREATE TABLE `expense` (
  `id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `expenseDate` datetime(3) NOT NULL,
  `categoryId` int(11) NOT NULL,
  `branchId` int(11) NOT NULL,
  `notes` text DEFAULT NULL,
  `receiptImageUrl` varchar(500) DEFAULT NULL,
  `createdBy` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `expensecategory`
--

CREATE TABLE `expensecategory` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `inventorytransaction`
--

CREATE TABLE `inventorytransaction` (
  `id` int(11) NOT NULL,
  `productId` varchar(255) NOT NULL,
  `branchId` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unitPrice` decimal(10,2) NOT NULL,
  `totalPrice` decimal(10,2) NOT NULL,
  `transactionDate` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `notes` text DEFAULT NULL,
  `employeeId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `inventorytransaction`
--

INSERT INTO `inventorytransaction` (`id`, `productId`, `branchId`, `quantity`, `unitPrice`, `totalPrice`, `transactionDate`, `notes`, `employeeId`) VALUES
(1, 'c48e9161-ec1c-4503-b4e1-efcfb582b8e8', 12, 10, 0.03, 0.30, '2026-03-15 08:15:30.118', '', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `notification`
--

CREATE TABLE `notification` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `message` text NOT NULL,
  `isRead` tinyint(1) NOT NULL DEFAULT 0,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order`
--

CREATE TABLE `order` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `totalAmount` decimal(10,2) NOT NULL,
  `paymentMethod` enum('cash','credit_card','bank_transfer','e_wallet','momo') NOT NULL,
  `paymentStatus` enum('pending','completed','failed','refunded','cancelled') NOT NULL DEFAULT 'pending',
  `orderStatus` enum('pending','confirmed','shipping','delivered','cancelled') NOT NULL DEFAULT 'pending',
  `shippingAddress` text DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `transactionId` varchar(191) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `order`
--

INSERT INTO `order` (`id`, `userId`, `totalAmount`, `paymentMethod`, `paymentStatus`, `orderStatus`, `shippingAddress`, `phone`, `notes`, `transactionId`, `createdAt`, `updatedAt`) VALUES
(1, 2, 10000.00, 'cash', 'completed', 'delivered', NULL, NULL, NULL, 'ORD_1775812853510_1759', '2026-04-10 09:20:53.512', '2026-04-10 09:21:14.143');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orderitem`
--

CREATE TABLE `orderitem` (
  `id` int(11) NOT NULL,
  `orderId` int(11) NOT NULL,
  `productId` varchar(255) NOT NULL,
  `name` varchar(191) NOT NULL,
  `imageUrl` varchar(500) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `orderitem`
--

INSERT INTO `orderitem` (`id`, `orderId`, `productId`, `name`, `imageUrl`, `price`, `quantity`) VALUES
(1, 1, 'c48e9161-ec1c-4503-b4e1-efcfb582b8e8', 'Thuốc nhuộm', 'https://image.hsv-tech.io/0x1920/bbx/common/2adbe95a-dc2d-4684-a522-051c27f874ca.webp', 10000.00, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `payment`
--

CREATE TABLE `payment` (
  `id` int(11) NOT NULL,
  `bookingId` int(11) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `paymentMethod` enum('cash','credit_card','bank_transfer','e_wallet','momo') NOT NULL,
  `paymentStatus` enum('pending','completed','failed','refunded','cancelled') NOT NULL DEFAULT 'pending',
  `provider` enum('momo','vnpay','zalopay','other') DEFAULT NULL,
  `transactionId` varchar(191) DEFAULT NULL,
  `paymentDate` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `notes` text DEFAULT NULL,
  `extraData` text DEFAULT NULL,
  `signature` text DEFAULT NULL,
  `requestId` varchar(255) DEFAULT NULL,
  `responseData` text DEFAULT NULL,
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `payment`
--

INSERT INTO `payment` (`id`, `bookingId`, `amount`, `paymentMethod`, `paymentStatus`, `provider`, `transactionId`, `paymentDate`, `notes`, `extraData`, `signature`, `requestId`, `responseData`, `updatedAt`) VALUES
(1, NULL, 10000.00, 'momo', 'pending', 'momo', 'MOMO_1773562571197', '2026-03-15 08:16:11.412', 'pay with MoMo', '{\"cartId\":\"cmmrhcqrd0001vrhktln18to3\"}', NULL, 'MOMO_1773562571197', '{\"payUrl\":\"https://test-payment.momo.vn/v2/gateway/pay?t=TU9NT3xNT01PXzE3NzM1NjI1NzExOTc&s=b14ce5591b2ee9a3aac33422b31eec038a6bf8f5231b38528119403fdcb1290c\",\"orderId\":\"MOMO_1773562571197\",\"requestId\":\"MOMO_1773562571197\"}', '2026-03-15 08:16:11.412'),
(2, NULL, 10000.00, 'cash', 'pending', NULL, 'ORD_1773562580659_906', '2026-03-15 08:16:20.674', 'Order placed through website', '{\"items\":[{\"productId\":\"c48e9161-ec1c-4503-b4e1-efcfb582b8e8\",\"name\":\"Thuốc nhuộm\",\"quantity\":1,\"price\":\"10000\"}],\"notes\":\"Order placed through website\"}', NULL, NULL, NULL, '2026-03-15 08:16:20.674');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product`
--

CREATE TABLE `product` (
  `id` varchar(255) NOT NULL,
  `name` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `shortDescription` varchar(500) DEFAULT NULL,
  `brand` varchar(191) DEFAULT NULL,
  `brandSlug` varchar(191) DEFAULT NULL,
  `category` varchar(191) DEFAULT NULL,
  `categorySlug` varchar(191) DEFAULT NULL,
  `subcategory` varchar(191) DEFAULT NULL,
  `subcategorySlug` varchar(191) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `listedPrice` decimal(10,2) NOT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  `discountPercent` int(11) NOT NULL DEFAULT 0,
  `isDiscount` tinyint(1) NOT NULL DEFAULT 0,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `minimumStock` int(11) NOT NULL DEFAULT 5,
  `isOutOfStock` tinyint(1) NOT NULL DEFAULT 0,
  `imageUrl` varchar(500) DEFAULT NULL,
  `sku` varchar(191) DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `ingredients` text DEFAULT NULL,
  `manual` text DEFAULT NULL,
  `ratingScore` double NOT NULL DEFAULT 0,
  `totalSold` int(11) NOT NULL DEFAULT 0,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product`
--

INSERT INTO `product` (`id`, `name`, `slug`, `description`, `shortDescription`, `brand`, `brandSlug`, `category`, `categorySlug`, `subcategory`, `subcategorySlug`, `price`, `listedPrice`, `cost`, `discountPercent`, `isDiscount`, `quantity`, `minimumStock`, `isOutOfStock`, `imageUrl`, `sku`, `tags`, `ingredients`, `manual`, `ratingScore`, `totalSold`, `isActive`, `createdAt`, `updatedAt`) VALUES
('c48e9161-ec1c-4503-b4e1-efcfb582b8e8', 'Thuốc nhuộm', 'thuc-nhum', 'Thuốc nhuộm', 'Thuốc nhuộm', 'Thuốc nhuộm', 'thuc-nhum', 'Thuốc', 'thuc', 'Thuốc', 'thuc', 10000.00, 10000.00, 10000.00, 0, 0, 10, 5, 0, 'https://image.hsv-tech.io/0x1920/bbx/common/2adbe95a-dc2d-4684-a522-051c27f874ca.webp', 'Thuốc', 'Thuốc ', '', '', 0, 0, 1, '2026-03-15 08:00:09.852', '2026-03-15 08:15:30.120');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `productimage`
--

CREATE TABLE `productimage` (
  `id` int(11) NOT NULL,
  `productId` varchar(255) NOT NULL,
  `name` varchar(191) NOT NULL,
  `url` varchar(500) NOT NULL,
  `alt` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `productvariant`
--

CREATE TABLE `productvariant` (
  `id` int(11) NOT NULL,
  `productId` varchar(255) NOT NULL,
  `name` varchar(191) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `listedPrice` decimal(10,2) NOT NULL,
  `sku` varchar(191) DEFAULT NULL,
  `imageUrl` varchar(500) DEFAULT NULL,
  `isDiscount` tinyint(1) NOT NULL DEFAULT 0,
  `discountPercent` int(11) NOT NULL DEFAULT 0,
  `isOutOfStock` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `productvariant`
--

INSERT INTO `productvariant` (`id`, `productId`, `name`, `price`, `listedPrice`, `sku`, `imageUrl`, `isDiscount`, `discountPercent`, `isOutOfStock`) VALUES
(1, 'c48e9161-ec1c-4503-b4e1-efcfb582b8e8', 'small', 111.00, 111.00, '', '', 0, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `promotion`
--

CREATE TABLE `promotion` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `code` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `discountType` enum('percentage','fixed_amount','free_service') NOT NULL,
  `discountValue` decimal(10,2) NOT NULL,
  `startDate` datetime(3) NOT NULL,
  `endDate` datetime(3) NOT NULL,
  `minimumPurchase` decimal(10,2) NOT NULL DEFAULT 0.00,
  `maximumDiscount` decimal(10,2) DEFAULT NULL,
  `usageLimit` int(11) DEFAULT NULL,
  `currentUsage` int(11) NOT NULL DEFAULT 0,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `review`
--

CREATE TABLE `review` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `branchId` int(11) DEFAULT NULL,
  `serviceId` int(11) DEFAULT NULL,
  `rating` int(11) NOT NULL,
  `content` text DEFAULT NULL,
  `story` text DEFAULT NULL,
  `imageUrl` varchar(500) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `review`
--

INSERT INTO `review` (`id`, `userId`, `branchId`, `serviceId`, `rating`, `content`, `story`, `imageUrl`, `createdAt`, `updatedAt`) VALUES
(1, 2, 1, 5, 5, NULL, 'dsa', NULL, '2026-04-10 06:31:35.656', '2026-04-10 06:31:35.656'),
(2, 2, 3, 6, 5, NULL, 'dsadaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', NULL, '2026-04-10 06:32:10.479', '2026-04-10 06:32:10.479'),
(3, 2, 3, 4, 4, NULL, 'fgdf', '/uploads/d4360fab-7438-40c1-82f4-f00b0a20ce39-235719521.png', '2026-04-10 06:49:15.419', '2026-04-10 06:49:15.419'),
(4, 2, 3, 6, 5, NULL, 'ok', '', '2026-04-10 09:00:35.025', '2026-04-10 09:00:35.025');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `schedule`
--

CREATE TABLE `schedule` (
  `id` int(11) NOT NULL,
  `employeeId` int(11) NOT NULL,
  `branchId` int(11) NOT NULL,
  `dayOfWeek` int(11) NOT NULL,
  `startTime` time NOT NULL,
  `endTime` time NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `service`
--

CREATE TABLE `service` (
  `id` int(11) NOT NULL,
  `serviceName` varchar(191) NOT NULL,
  `estimatedTime` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `createdAt` datetime(3) DEFAULT current_timestamp(3),
  `description` varchar(500) DEFAULT NULL,
  `bannerImageUrl` varchar(500) DEFAULT NULL,
  `categoryId` int(11) NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `updatedAt` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `service`
--

INSERT INTO `service` (`id`, `serviceName`, `estimatedTime`, `price`, `createdAt`, `description`, `bannerImageUrl`, `categoryId`, `isActive`, `updatedAt`) VALUES
(1, 'CẮT TÓC KHOANG THƯƠNG GIA', 50, 299000.00, '2026-03-15 07:39:14.554', 'Dịch vụ Cắt Tóc Khoang Thương Gia - Mang đến trải nghiệm dịch vụ đỉnh cao lần\nđầu tiên xuất hiện tại Việt Nam', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutThuongGia/banner.png', 3, 1, '2026-03-15 07:39:14.557'),
(2, 'Combo Cắt Gội Massage', 45, 199000.00, '2026-03-15 07:39:14.568', 'Dịch vụ được yêu thích nhất bao gồm Cắt - Gội - Massage thư giãn', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo1/banner.png', 2, 1, '2026-03-15 07:39:14.570'),
(3, 'Combo Cắt Gội Massage Cổ Vai gáy', 55, 249000.00, '2026-03-15 07:39:14.588', 'Quy trình Cắt Gội & Massage lưng, cổ vai gáy giãn cơ, thư giãn xua tan căng\nthẳng.', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/banner.png', 4, 1, '2026-03-15 07:39:14.589'),
(4, 'Combo cắt gội chăm sóc da chuyên sâu', 65, 299000.00, '2026-03-15 07:39:14.598', 'Quy trình Cắt Gội & Massage cổ vai gáy, kết hợp đắp mặt nạ mát lạnh & tẩy da\nchết căng mịn.', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/banner.png', 2, 1, '2026-03-15 07:39:14.599'),
(5, 'Combo cắt gội massage đá nóng himalaya', 70, 399000.00, '2026-03-15 07:39:14.608', 'Quy trình Cắt Gội & Massage bấm lưng, cổ vai gáy bằng đá nóng giãn cơ, thư giãn\nxua tan căng thẳng.', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/banner.png', 5, 1, '2026-03-15 07:39:14.609'),
(6, 'combo cắt gội chăm sóc da & lấy nhân mụn chuyên sâu', 70, 399000.00, '2026-03-15 07:39:14.618', 'Quy trình Cắt Gội & Chăm sóc da - Lấy nhân mụn chuyên sâu chuẩn y khoa', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/banner.png', 3, 1, '2026-03-15 07:39:14.619');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `servicecategory`
--

CREATE TABLE `servicecategory` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `iconUrl` varchar(500) DEFAULT NULL,
  `displayOrder` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `servicecategory`
--

INSERT INTO `servicecategory` (`id`, `name`, `description`, `iconUrl`, `displayOrder`) VALUES
(1, 'Cắt tóc', 'Danh mục dịch vụ Cắt tóc', NULL, 1),
(2, 'Uốn tóc', 'Danh mục dịch vụ Uốn tóc', NULL, 2),
(3, 'Nhuộm tóc', 'Danh mục dịch vụ Nhuộm tóc', NULL, 3),
(4, 'Chăm sóc da', 'Danh mục dịch vụ Chăm sóc da', NULL, 4),
(5, 'Khác', 'Danh mục dịch vụ Khác', NULL, 5);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `servicestep`
--

CREATE TABLE `servicestep` (
  `id` int(11) NOT NULL,
  `serviceId` int(11) NOT NULL,
  `stepOrder` int(11) NOT NULL,
  `stepTitle` varchar(191) NOT NULL,
  `stepDescription` text DEFAULT NULL,
  `stepImageUrl` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `servicestep`
--

INSERT INTO `servicestep` (`id`, `serviceId`, `stepOrder`, `stepTitle`, `stepDescription`, `stepImageUrl`) VALUES
(1, 1, 1, 'Khai huyệt', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutThuongGia/1.png'),
(2, 1, 2, 'Rửa mặt & Massage mặt', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutThuongGia/2.png'),
(3, 1, 3, 'Hút mụn', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutThuongGia/3.png'),
(4, 1, 4, 'Phun Hoa Hồng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutThuongGia/4.png'),
(5, 1, 5, 'Gội đầu & Massage đầu', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutThuongGia/5.png'),
(6, 1, 6, 'Rửa tai & Ngoáy tai', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutThuongGia/6.png'),
(7, 1, 7, 'Xối nước thác đổ', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutThuongGia/7.png'),
(8, 1, 8, 'Cắt tóc', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutThuongGia/8.png'),
(9, 2, 1, 'Khai huyệt sâu', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo1/1.png'),
(10, 2, 2, 'Rửa, massage mặt', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo1/2.png'),
(11, 2, 3, 'Hút mụn làm sạch', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo1/3.png'),
(12, 2, 4, 'Phun sương hoa hồng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo1/4.png'),
(13, 2, 5, 'Xối mắt thác đổ', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo1/5.png'),
(14, 2, 6, 'Gội đầu sạch sâu', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo1/6.png'),
(15, 2, 7, 'Thư giãn cổ', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo1/7.png'),
(16, 2, 8, 'Đấm lưng thư giãn', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo1/8.png'),
(17, 2, 9, 'Cắt tóc', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo1/9.png'),
(18, 2, 10, 'Sấy tóc', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo1/11.png'),
(19, 3, 1, 'Khai huyệt mặt', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/1.png'),
(20, 3, 2, 'Massage huyệt đầu', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/2.png'),
(21, 3, 3, 'Rửa mặt & Massage mặt', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/3.png'),
(22, 3, 4, 'Hút mụn & Phun nước hoa hồng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/4.png'),
(23, 3, 5, 'Tẩy da chết & đắp mặt nạ', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/5.png'),
(24, 3, 6, 'Massage cổ vai gáy', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/6.png'),
(25, 3, 7, 'Rửa tai & Massage tai', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/7.png'),
(26, 3, 8, 'Xối nước thác đổ', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/8.png'),
(27, 3, 9, 'Kéo khăn giãn cơ & đấm lưng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/10.png'),
(28, 3, 10, 'Cắt tóc', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/11.png'),
(29, 3, 11, 'Sấy tóc', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo2/12.png'),
(30, 4, 1, 'Tẩy trang & Rửa mặt sạch', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/1.png'),
(31, 4, 2, 'Hút mụn & Phun nước hoa hồng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/2.png'),
(32, 4, 3, 'Massage mặt nâng cơ', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/3.png'),
(33, 4, 4, 'Đắp mặt nạ & chiếu sáng sinh học', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/4.png'),
(34, 4, 5, 'Tẩy da chết', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/5.png'),
(35, 4, 6, 'Điện di tinh chất & Bôi kem chống nắng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/6.png'),
(36, 4, 7, 'Gội đầu sạch gàu', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/7.png'),
(37, 4, 8, 'Rửa tai bọt & Ngoáy tai', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/8.png'),
(38, 4, 9, 'Massage cổ vai gáy & tay', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/9.png'),
(39, 4, 10, 'Đấm lưng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/10.png'),
(40, 4, 11, 'Cắt tóc', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/11.png'),
(41, 4, 12, 'Sấy tóc', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo3/15.png'),
(42, 5, 1, 'Massage vùng lưng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/1.png'),
(43, 5, 2, 'Massage nửa lưng dưới thắt lưng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/2.png'),
(44, 5, 3, 'Massage đá nóng lưng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/3.png'),
(45, 5, 4, 'Quấn đai nóng lưng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/4.png'),
(46, 5, 5, 'Massage mở huyệt mặt', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/5.png'),
(47, 5, 6, 'Rửa mặt', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/6.png'),
(48, 5, 7, 'Massage mặt', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/7.png'),
(49, 5, 8, 'Hút mụn', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/8.png'),
(50, 5, 9, 'Phun hoa hồng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/9.png'),
(51, 5, 10, 'Gội đầu', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/10.png'),
(52, 5, 11, 'Massage đầu', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/11.png'),
(53, 5, 12, 'Rửa tai & Ngoáy tai', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/12.png'),
(54, 5, 13, 'Xối nước thác đổ', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/13.png'),
(55, 5, 14, 'Massage tay', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/14.png'),
(56, 5, 15, 'Cắt tóc', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/15.png'),
(57, 5, 16, 'Sấy tóc', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo4/16.png'),
(58, 6, 1, 'Tẩy trang & Rửa mặt sạch', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/1.png'),
(59, 6, 2, 'Xông hơi & Sát khuẩn trước', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/2.png'),
(60, 6, 3, 'Lấy nhân mụn sạch', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/3.png'),
(61, 6, 4, 'Phun hoa hồng', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/4.png'),
(62, 6, 5, 'Sát khuẩn sau', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/5.png'),
(63, 6, 6, 'Sử dụng máy tia điện tím & Máy ánh sáng sinh học', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/6.png'),
(64, 6, 7, 'Massage cổ vai gáy & tay', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/7.png'),
(65, 6, 8, 'Bôi tinh chất serum & di điện tinh lạnh khóa tinh chất', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/8.png'),
(66, 6, 9, 'Gội đầu sạch gàu', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/9.png'),
(67, 6, 10, 'Rửa tai bọt & Ngoáy tai', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/10.png'),
(68, 6, 11, 'Cắt tóc', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/11.png'),
(69, 6, 12, 'Sấy tóc', '', 'https://storage.30shine.com/web/v4/images/cat-goi-combo/CutCombo5/12.png');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `password` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone` varchar(191) NOT NULL,
  `role` enum('admin','receptionist','barber','customer','manager') NOT NULL,
  `gender` tinyint(1) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `birthDate` date DEFAULT NULL,
  `CCCD` varchar(191) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `availabilityStatus` enum('available','unavailable') DEFAULT NULL,
  `createdAt` datetime(3) DEFAULT current_timestamp(3),
  `fullName` varchar(191) NOT NULL,
  `avatarUrl` varchar(500) DEFAULT NULL,
  `lastLoginAt` datetime(3) DEFAULT NULL,
  `loyaltyPoints` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `user`
--

INSERT INTO `user` (`id`, `password`, `email`, `phone`, `role`, `gender`, `address`, `birthDate`, `CCCD`, `status`, `availabilityStatus`, `createdAt`, `fullName`, `avatarUrl`, `lastLoginAt`, `loyaltyPoints`) VALUES
(1, 'admin', 'admin@admin.com', 'admin', 'admin', NULL, NULL, NULL, NULL, 'active', 'available', '2026-10-16 13:03:38.560', 'admin', NULL, NULL, 0),
(2, 'Password', 'BichQuan.7kang@yahoo.com', '0901972380', 'customer', 0, 'dsadsadas', '2025-05-21', '^(045|173|266)018374189', 'active', 'available', '2026-10-16 13:03:38.560', 'Huy Vũ Lý', NULL, NULL, 422),
(3, 'Password', 'LeGiang23@gmail.com', '0874761238', 'customer', 0, '686 Thiện Tâm Gateway', '2025-05-02', '^(052|118|281)793697316', 'active', 'available', '2026-10-16 13:03:38.560', 'An Nam Đào', NULL, NULL, 328),
(4, 'Password', 'ThanhLan.Vu31@yahoo.com', '0700097098', 'customer', 1, '5536 Việt Quyết Route', '2025-11-13', '^(086|102|237)876371136', 'active', 'available', '2026-10-16 13:03:38.560', 'Đạt Dũng Vũ', NULL, NULL, 182),
(5, 'Password', 'Bich7kiep70@gmail.com', '0527285090', 'customer', 1, '68634 Lý Springs', '2025-12-02', '^(032|184|264)291081726', 'active', 'available', '2026-10-16 13:03:38.560', 'Cảnh Tuấn Vũ', NULL, NULL, 403),
(6, 'Password', 'TruongVu.Ngo53@yahoo.com', '0353795902', 'customer', 1, '461 Vân Khánh Court', '2026-01-26', '^(069|178|233)405939836', 'active', 'available', '2026-10-16 13:03:38.560', 'Trung Anh Nguyễn', NULL, NULL, 450),
(7, 'Password', 'PhiKhanh22@gmail.com', '0585936053', 'customer', 0, '762 Thục Nhi Course', '2025-04-05', '^(076|186|206)035759058', 'active', 'available', '2026-10-16 13:03:38.560', 'Phương Châu Hoàng', NULL, NULL, 179),
(8, 'Password', 'BaTung49@gmail.com', '0707227123', 'customer', 0, '8780 Dương Burgs', '2025-11-21', '^(062|145|212)662717861', 'active', 'available', '2026-10-16 13:03:38.560', 'Tấn Lợi Lâm', NULL, NULL, 18),
(9, 'Password', 'NgocCanh_Ho10@yahoo.com', '0544630580', 'customer', 0, '80355 Lê Ville', '2025-05-23', '^(044|198|260)554406813', 'active', 'available', '2026-10-16 13:03:38.560', 'Kiều Nương Phùng', NULL, NULL, 287),
(10, 'Password', 'VanPhuong80@yahoo.com', '0739321056', 'customer', 1, '539 Vân Quyên Harbor', '2026-01-15', '^(008|117|217)867073035', 'active', 'available', '2026-10-16 13:03:38.560', 'Minh Triết Lâm', NULL, NULL, 182),
(11, 'Password', 'HungNgoc_Tran@yahoo.com', '0744901970', 'customer', 1, '7607 Xuân Phương Roads', '2025-11-29', '^(090|123|273)832292034', 'active', 'available', '2026-01-15 19:23:03.812', 'Sao Mai Ngô', NULL, NULL, 27),
(12, 'Password', '7kinhToan64@hotmail.com', '0516277074', 'customer', 0, '244 Vũ Dale', '2026-02-20', '^(032|198|284)119265540', 'active', 'available', '2026-10-16 13:03:38.560', 'Trọng Hà Phạm', NULL, NULL, 270),
(13, 'Password', 'ThuyHuyen.Tang@yahoo.com', '0726166270', 'customer', 1, '5455 Lâm Views', '2025-06-23', '^(027|186|281)291120520', 'active', 'available', '2026-10-16 13:03:38.560', 'Tùy Anh Hà', NULL, NULL, 429),
(14, 'Password', 'MinhMan66@gmail.com', '0980282024', 'customer', 1, '5927 Trần Valleys', '2025-07-31', '^(025|130|253)005673116', 'active', 'available', '2026-10-16 13:03:38.560', 'Tuyết Thanh Đào', NULL, NULL, 112),
(15, 'Password', 'NgocThi70@hotmail.com', '0902372399', 'customer', 1, '582 Phạm Orchard', '2025-04-10', '^(020|127|289)627276388', 'active', 'available', '2026-10-16 13:03:38.560', 'Hồng Trúc Lê', NULL, NULL, 451),
(16, 'Password', 'VanHa_Vuong@hotmail.com', '0743078705', 'customer', 1, '67513 Tô Extension', '2026-02-01', '^(004|105|290)407279494', 'active', 'available', '2026-10-16 13:03:38.560', 'Mạnh Dũng Tô', NULL, NULL, 132),
(17, 'Password', 'ThoiNhiem62@yahoo.com', '0910256137', 'customer', 1, '2615 Hồ Fort', '2025-12-12', '^(035|184|205)835166949', 'active', 'available', '2026-10-16 13:03:38.560', 'Hoàng Yến Đỗ', NULL, NULL, 237),
(18, 'Password', 'NamLoc.Le38@yahoo.com', '0707240547', 'customer', 0, '7622 Thúy Hường Flats', '2025-05-27', '^(048|108|281)790830187', 'active', 'available', '2026-10-16 13:03:38.560', 'Hải Đăng Vương', NULL, NULL, 339),
(19, 'Password', 'KienBinh_To@yahoo.com', '0828625300', 'customer', 1, '57691 Chính Tâm Hill', '2025-05-11', '^(019|113|241)065711294', 'active', 'available', '2026-10-16 13:03:38.560', 'Quốc Bình Lâm', NULL, NULL, 413),
(20, 'Password', 'DanhThanh_Nguyen@yahoo.com', '0517943090', 'customer', 0, '412 Trường Phu Lane', '2025-04-09', '^(012|102|249)104581991', 'active', 'available', '2026-10-16 13:03:38.560', 'Thiên Phú Phạm', NULL, NULL, 495),
(21, 'Password', 'ThuyLoan49@yahoo.com', '0890593229', 'customer', 1, '713 Hồng Hạnh Spurs', '2025-11-03', '^(001|135|254)753972138', 'active', 'available', '2026-10-16 13:03:38.560', 'Cẩm Ly Vương', NULL, NULL, 341),
(22, 'Password', 'KhacVu_Mai50@gmail.com', '0750307212', 'barber', 0, '91794 Mai Plains', '2025-03-22', '^(074|165|261)729099582', 'active', 'available', '2026-10-16 13:03:38.560', 'Thành Phương Lý', NULL, NULL, 0),
(23, 'Password', 'HuuHung_Phan21@hotmail.com', '0745010503', 'barber', 1, '29935 Bùi Villages', '2025-12-30', '^(064|134|251)600332475', 'active', 'available', '2026-10-16 13:03:38.560', 'Đình Phúc Đoàn', NULL, NULL, 0),
(24, 'Password', 'ThuThuy36@yahoo.com', '0312430399', 'barber', 0, '695 Tường Lân Run', '2025-07-08', '^(057|123|297)583635257', 'active', 'available', '2026-10-16 13:03:38.560', 'Hoàng Linh Phạm', NULL, NULL, 0),
(25, 'Password', 'TanLoi12@yahoo.com', '0837778396', 'barber', 1, '604 Hồ Shoals', '2026-01-15', '^(005|151|273)257042164', 'active', 'available', '2026-10-16 13:03:38.560', 'Phương Lan Hà', NULL, NULL, 0),
(26, 'Password', 'LamHa2@yahoo.com', '0733669027', 'barber', 1, '39526 Diệu Huyền Hollow', '2025-07-22', '^(074|183|202)867217472', 'active', 'available', '2025-09-17 18:28:49.849', 'Di Nhiên Vương', NULL, NULL, 0),
(27, 'Password', 'VanKhanh_Trinh@yahoo.com', '0903134433', 'barber', 0, '1690 Nguyễn Oval', '2025-09-17', '^(039|165|237)443648431', 'active', 'available', '2026-02-19 11:26:08.963', 'Mỹ Hoàn Lâm', NULL, NULL, 0),
(28, 'Password', 'HuyTuong18@yahoo.com', '0372677756', 'barber', 0, '3533 Bảo Chấn Greens', '2025-09-29', '^(050|124|298)876245145', 'active', 'available', '2025-08-05 16:01:59.088', 'Thái Sơn Đặng', NULL, NULL, 0),
(29, 'Password', 'ThuongThuat_7kang@yahoo.com', '0563908787', 'barber', 0, '168 Hữu Canh Villages', '2026-03-14', '^(058|105|281)275658895', 'active', 'available', '2025-10-04 10:21:32.182', 'Sỹ Thực Đoàn', NULL, NULL, 0),
(30, 'Password', 'DuyHung_Phung41@hotmail.com', '0930193809', 'barber', 1, '405 Lâm Gateway', '2025-06-01', '^(016|121|204)056568288', 'active', 'available', '2025-12-05 11:17:08.831', 'Thu Hồng Ngô', NULL, NULL, 0),
(31, 'Password', 'KimOanh9@yahoo.com', '0806355929', 'barber', 1, '676 Vũ Fork', '2025-03-30', '^(087|128|259)443834445', 'active', 'available', '2025-12-16 22:48:51.166', 'Thúy Kiều Tăng', NULL, NULL, 0),
(32, 'Password', 'NghiQuyen.Pham@gmail.com', '0981680558', 'receptionist', 1, '49658 Dương Hill', '2025-10-04', '^(066|160|252)595370433', 'active', 'available', '2026-02-06 17:07:39.416', 'Chiêu Phong Mai', NULL, NULL, 0),
(33, 'Password', 'LamTuyen_Vu29@gmail.com', '0784293038', 'receptionist', 1, '7519 Thành An Drives', '2025-10-25', '^(012|190|288)248874269', 'active', 'available', '2025-07-26 13:49:18.686', 'Thế Quyền Mai', NULL, NULL, 0),
(34, 'Password', 'XuanThien_Truong@hotmail.com', '0979932331', 'receptionist', 0, '13570 Thanh Huyền Ports', '2026-02-15', '^(052|195|299)809335098', 'active', 'available', '2026-02-13 13:30:16.615', 'Công Hậu Phạm', NULL, NULL, 0),
(35, '123456', 'khanh@gmail.com', '0825393726', 'customer', NULL, NULL, NULL, NULL, 'active', 'available', '2026-03-15 07:53:41.077', 'NGUYEN QUOC KHANH', NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `_prisma_migrations`
--

CREATE TABLE `_prisma_migrations` (
  `id` varchar(36) NOT NULL,
  `checksum` varchar(64) NOT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `migration_name` varchar(255) NOT NULL,
  `logs` text DEFAULT NULL,
  `rolled_back_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `applied_steps_count` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `_prisma_migrations`
--

INSERT INTO `_prisma_migrations` (`id`, `checksum`, `finished_at`, `migration_name`, `logs`, `rolled_back_at`, `started_at`, `applied_steps_count`) VALUES
('1661fc2d-fe76-4812-94a5-d86458f048d3', '29e49234abca837913778b1a06ef650c0bf6da7391edd65c306bc88d54607b00', '2026-03-15 07:37:04.394', '20250420104612_init', NULL, NULL, '2026-03-15 07:37:03.482', 1),
('3f5d6642-9fba-4319-9e7a-6bae947c0931', 'a155d77a7b1d3fc03170a7722679a825af9fcbb29ed26d8ab3ac263d9fcd8641', '2026-03-15 07:37:04.584', '20250423074921_remove_field', NULL, NULL, '2026-03-15 07:37:04.483', 1),
('876a5cdd-d2db-4cec-a2dd-eb2c9f176b78', '41728f4eb7e1b432cf689072fc2979d338600d4e85c6928f4b9d5282a8de200b', '2026-03-15 07:37:04.478', '20250423073541_remove_field', NULL, NULL, '2026-03-15 07:37:04.458', 1),
('9915fbf3-5e3a-4b98-a4e5-6d8194784c02', '488819291ce8b06e17e01c3bd9c188cbcbce0d380d4a371d767f31fe35507655', '2026-03-15 07:37:04.671', '20250428062556_change_field', NULL, NULL, '2026-03-15 07:37:04.585', 1),
('b02f14a2-b47c-4d1a-8899-8791bc58aa47', 'fe1b75a27f141acee2e31957b6f5a66b1c8b2dfe982c0d4d12ae24ef8456a1e2', '2026-03-15 07:37:04.452', '20250420181616_add_banner', NULL, NULL, '2026-03-15 07:37:04.428', 1),
('bdca1f6b-60e6-410c-840d-5677ad225efd', 'd7303856d11f717c18dee8e53377a5d554948837664d84a69909537f377c7081', '2026-03-15 07:37:04.423', '20250420174855_add_description', NULL, NULL, '2026-03-15 07:37:04.398', 1),
('eada26e0-8bee-49d6-bf5c-eb97a28ae1f0', '3c8d9a9475c426c33a9e5236cc85b4d0caad87678f7794c328eb0680620aa5c0', '2026-03-15 07:37:09.322', '20250518025233_add_branch_haircut', NULL, NULL, '2026-03-15 07:37:04.674', 1);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Booking_customerId_idx` (`customerId`),
  ADD KEY `Booking_employeeId_idx` (`employeeId`),
  ADD KEY `Booking_branchId_idx` (`branchId`),
  ADD KEY `Booking_promotionId_idx` (`promotionId`),
  ADD KEY `Booking_appointmentDate_idx` (`appointmentDate`);

--
-- Chỉ mục cho bảng `bookingservice`
--
ALTER TABLE `bookingservice`
  ADD PRIMARY KEY (`id`),
  ADD KEY `BookingService_bookingId_idx` (`bookingId`),
  ADD KEY `BookingService_serviceId_idx` (`serviceId`);

--
-- Chỉ mục cho bảng `branch`
--
ALTER TABLE `branch`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `branchemployee`
--
ALTER TABLE `branchemployee`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `BranchEmployee_branchId_employeeId_key` (`branchId`,`employeeId`),
  ADD KEY `BranchEmployee_branchId_idx` (`branchId`),
  ADD KEY `BranchEmployee_employeeId_idx` (`employeeId`);

--
-- Chỉ mục cho bảng `branchinventory`
--
ALTER TABLE `branchinventory`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `BranchInventory_branchId_productId_key` (`branchId`,`productId`),
  ADD KEY `BranchInventory_branchId_idx` (`branchId`),
  ADD KEY `BranchInventory_productId_idx` (`productId`);

--
-- Chỉ mục cho bảng `branchservice`
--
ALTER TABLE `branchservice`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `BranchService_branchId_serviceId_key` (`branchId`,`serviceId`),
  ADD KEY `BranchService_branchId_idx` (`branchId`),
  ADD KEY `BranchService_serviceId_idx` (`serviceId`);

--
-- Chỉ mục cho bảng `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Cart_userId_key` (`userId`),
  ADD KEY `Cart_userId_idx` (`userId`);

--
-- Chỉ mục cho bảng `cartitem`
--
ALTER TABLE `cartitem`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `CartItem_cartId_productId_key` (`cartId`,`productId`),
  ADD KEY `CartItem_productId_idx` (`productId`);

--
-- Chỉ mục cho bảng `expense`
--
ALTER TABLE `expense`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Expense_categoryId_idx` (`categoryId`),
  ADD KEY `Expense_branchId_idx` (`branchId`),
  ADD KEY `Expense_createdBy_idx` (`createdBy`);

--
-- Chỉ mục cho bảng `expensecategory`
--
ALTER TABLE `expensecategory`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `inventorytransaction`
--
ALTER TABLE `inventorytransaction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `InventoryTransaction_productId_idx` (`productId`),
  ADD KEY `InventoryTransaction_branchId_idx` (`branchId`),
  ADD KEY `InventoryTransaction_employeeId_idx` (`employeeId`);

--
-- Chỉ mục cho bảng `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Notification_userId_idx` (`userId`);

--
-- Chỉ mục cho bảng `order`
--
ALTER TABLE `order`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Order_transactionId_key` (`transactionId`),
  ADD KEY `Order_userId_idx` (`userId`),
  ADD KEY `Order_orderStatus_idx` (`orderStatus`),
  ADD KEY `Order_createdAt_idx` (`createdAt`);

--
-- Chỉ mục cho bảng `orderitem`
--
ALTER TABLE `orderitem`
  ADD PRIMARY KEY (`id`),
  ADD KEY `OrderItem_orderId_idx` (`orderId`),
  ADD KEY `OrderItem_productId_idx` (`productId`);

--
-- Chỉ mục cho bảng `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Payment_transactionId_key` (`transactionId`),
  ADD KEY `Payment_bookingId_idx` (`bookingId`),
  ADD KEY `Payment_transactionId_idx` (`transactionId`),
  ADD KEY `Payment_paymentStatus_idx` (`paymentStatus`);

--
-- Chỉ mục cho bảng `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Product_slug_key` (`slug`),
  ADD UNIQUE KEY `Product_sku_key` (`sku`),
  ADD KEY `Product_slug_idx` (`slug`),
  ADD KEY `Product_brandSlug_idx` (`brandSlug`),
  ADD KEY `Product_categorySlug_idx` (`categorySlug`),
  ADD KEY `Product_subcategorySlug_idx` (`subcategorySlug`);

--
-- Chỉ mục cho bảng `productimage`
--
ALTER TABLE `productimage`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ProductImage_productId_idx` (`productId`);

--
-- Chỉ mục cho bảng `productvariant`
--
ALTER TABLE `productvariant`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ProductVariant_sku_key` (`sku`),
  ADD KEY `ProductVariant_productId_idx` (`productId`);

--
-- Chỉ mục cho bảng `promotion`
--
ALTER TABLE `promotion`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Promotion_code_key` (`code`);

--
-- Chỉ mục cho bảng `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Review_userId_idx` (`userId`),
  ADD KEY `Review_branchId_idx` (`branchId`),
  ADD KEY `Review_serviceId_idx` (`serviceId`);

--
-- Chỉ mục cho bảng `schedule`
--
ALTER TABLE `schedule`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Schedule_employeeId_idx` (`employeeId`),
  ADD KEY `Schedule_branchId_idx` (`branchId`);

--
-- Chỉ mục cho bảng `service`
--
ALTER TABLE `service`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Service_categoryId_idx` (`categoryId`);

--
-- Chỉ mục cho bảng `servicecategory`
--
ALTER TABLE `servicecategory`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `servicestep`
--
ALTER TABLE `servicestep`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ServiceStep_serviceId_idx` (`serviceId`);

--
-- Chỉ mục cho bảng `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `User_CCCD_key` (`CCCD`);

--
-- Chỉ mục cho bảng `_prisma_migrations`
--
ALTER TABLE `_prisma_migrations`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `booking`
--
ALTER TABLE `booking`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT cho bảng `bookingservice`
--
ALTER TABLE `bookingservice`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `branch`
--
ALTER TABLE `branch`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `branchemployee`
--
ALTER TABLE `branchemployee`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT cho bảng `branchinventory`
--
ALTER TABLE `branchinventory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `branchservice`
--
ALTER TABLE `branchservice`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `expense`
--
ALTER TABLE `expense`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `expensecategory`
--
ALTER TABLE `expensecategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `inventorytransaction`
--
ALTER TABLE `inventorytransaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `notification`
--
ALTER TABLE `notification`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `order`
--
ALTER TABLE `order`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `orderitem`
--
ALTER TABLE `orderitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `payment`
--
ALTER TABLE `payment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `productimage`
--
ALTER TABLE `productimage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `productvariant`
--
ALTER TABLE `productvariant`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `promotion`
--
ALTER TABLE `promotion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `review`
--
ALTER TABLE `review`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `schedule`
--
ALTER TABLE `schedule`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `service`
--
ALTER TABLE `service`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `servicecategory`
--
ALTER TABLE `servicecategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `servicestep`
--
ALTER TABLE `servicestep`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT cho bảng `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `Booking_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `branch` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Booking_customerId_fkey` FOREIGN KEY (`customerId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Booking_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `Booking_promotionId_fkey` FOREIGN KEY (`promotionId`) REFERENCES `promotion` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `bookingservice`
--
ALTER TABLE `bookingservice`
  ADD CONSTRAINT `BookingService_bookingId_fkey` FOREIGN KEY (`bookingId`) REFERENCES `booking` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `BookingService_serviceId_fkey` FOREIGN KEY (`serviceId`) REFERENCES `service` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `branchemployee`
--
ALTER TABLE `branchemployee`
  ADD CONSTRAINT `BranchEmployee_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `branch` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `BranchEmployee_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `branchinventory`
--
ALTER TABLE `branchinventory`
  ADD CONSTRAINT `BranchInventory_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `branch` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `BranchInventory_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `branchservice`
--
ALTER TABLE `branchservice`
  ADD CONSTRAINT `BranchService_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `branch` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `BranchService_serviceId_fkey` FOREIGN KEY (`serviceId`) REFERENCES `service` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `Cart_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `cartitem`
--
ALTER TABLE `cartitem`
  ADD CONSTRAINT `CartItem_cartId_fkey` FOREIGN KEY (`cartId`) REFERENCES `cart` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `CartItem_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `product` (`id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `expense`
--
ALTER TABLE `expense`
  ADD CONSTRAINT `Expense_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `branch` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `Expense_categoryId_fkey` FOREIGN KEY (`categoryId`) REFERENCES `expensecategory` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `Expense_createdBy_fkey` FOREIGN KEY (`createdBy`) REFERENCES `user` (`id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `inventorytransaction`
--
ALTER TABLE `inventorytransaction`
  ADD CONSTRAINT `InventoryTransaction_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `branch` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `InventoryTransaction_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `user` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `InventoryTransaction_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `product` (`id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `notification`
--
ALTER TABLE `notification`
  ADD CONSTRAINT `Notification_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `order`
--
ALTER TABLE `order`
  ADD CONSTRAINT `Order_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `orderitem`
--
ALTER TABLE `orderitem`
  ADD CONSTRAINT `OrderItem_orderId_fkey` FOREIGN KEY (`orderId`) REFERENCES `order` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `OrderItem_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `product` (`id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `Payment_bookingId_fkey` FOREIGN KEY (`bookingId`) REFERENCES `booking` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `productimage`
--
ALTER TABLE `productimage`
  ADD CONSTRAINT `ProductImage_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `productvariant`
--
ALTER TABLE `productvariant`
  ADD CONSTRAINT `ProductVariant_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `review`
--
ALTER TABLE `review`
  ADD CONSTRAINT `Review_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `branch` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `Review_serviceId_fkey` FOREIGN KEY (`serviceId`) REFERENCES `service` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `Review_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `schedule`
--
ALTER TABLE `schedule`
  ADD CONSTRAINT `Schedule_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `branch` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Schedule_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `service`
--
ALTER TABLE `service`
  ADD CONSTRAINT `Service_categoryId_fkey` FOREIGN KEY (`categoryId`) REFERENCES `servicecategory` (`id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `servicestep`
--
ALTER TABLE `servicestep`
  ADD CONSTRAINT `ServiceStep_serviceId_fkey` FOREIGN KEY (`serviceId`) REFERENCES `service` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
