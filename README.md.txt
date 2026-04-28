# Hair Salon Management System - Fullstack

Hệ thống quản lý đặt lịch và bán sản phẩm cho tiệm tóc, hỗ trợ vận hành trên mạng Local.

## Phân quyền hệ thống (5 Roles)
Dựa trên tài liệu mô tả, hệ thống được thiết kế với các quyền hạn:
- **Customer:** Xem dịch vụ, đặt lịch, mua sản phẩm, đánh giá (Nụ cười DV).
- **Barber:** Quản lý lịch hẹn cá nhân, cập nhật trạng thái ca làm.
- **Receptionist (Lễ tân):** Check-in khách, quản lý đơn hàng sản phẩm, thanh toán.
- **Manager:** Quản lý chi nhánh và báo cáo.
- **Admin:** Quyền tối cao, quản lý nhân viên, doanh thu và cấu hình hệ thống.

## Công nghệ sử dụng
- **Frontend:** React.js 
- **Backend:** Node.js, Express, Prisma ORM 
- **Database:** MySQL 

## Hướng dẫn cài đặt nhanh
1. **Database:** Import file `haircut (1).sql` vào MySQL.
2. **Backend:** - `cd be`
   - `npm install`
   - Cấu hình file `.env` (DATABASE_URL)
   - `npm start`
3. **Frontend:**
   - `cd fe`
   - `npm install`
   - `npm start`
