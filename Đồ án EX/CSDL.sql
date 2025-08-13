-- =================================================================
-- SCRIPT TẠO CƠ SỞ DỮ LIỆU HỆ THỐNG QUẢN LÝ KHÁCH SẠN
-- =================================================================

-- Tạo database
CREATE DATABASE QLKS;
GO

-- Sử dụng database vừa tạo
USE QLKS;
GO

-- =================================================================
-- 1. TẠO BẢNG NGUOIDUNG (User)
-- =================================================================
CREATE TABLE NGUOIDUNG (
    MaNguoiDung VARCHAR(10) PRIMARY KEY,
    TenDangNhap VARCHAR(50) UNIQUE NOT NULL,
    MatKhau VARCHAR(100) NOT NULL,
    HoTen NVARCHAR(50) NOT NULL,
    Email VARCHAR(50) UNIQUE,
    SDT VARCHAR(15)
);

-- =================================================================
-- 2. TẠO BẢNG KHACHHANG (Customer)
-- =================================================================
CREATE TABLE KHACHHANG (
    MaKH VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(50) NOT NULL,
    CCCD VARCHAR(12) UNIQUE,
    SDT VARCHAR(15),
    Email VARCHAR(50),
    DiaChi NVARCHAR(100)
);

-- =================================================================
-- 3. TẠO BẢNG LOAIPHONG (RoomType)
-- =================================================================
CREATE TABLE LOAIPHONG (
    MaLoaiPhong VARCHAR(10) PRIMARY KEY,
    TenLoaiPhong NVARCHAR(50) NOT NULL,
    GiaPhong DECIMAL(18,2) NOT NULL,
    GiaCaoDiem DECIMAL(18,2) NOT NULL,
    SoNguoiToiDa INT NOT NULL,
    DienTich FLOAT,
    [View] NVARCHAR(50),
    TienNghi NVARCHAR(500),
    MoTa NVARCHAR(500)
);

-- =================================================================
-- 4. TẠO BẢNG PHONG (Room)
-- =================================================================
CREATE TABLE PHONG (
    MaPhong VARCHAR(10) PRIMARY KEY,
    SoPhong VARCHAR(10) UNIQUE NOT NULL,
    MaLoaiPhong VARCHAR(10) NOT NULL,
    TrangThai NVARCHAR(50) NOT NULL DEFAULT N'Trống',
    Tang INT NOT NULL,
    FOREIGN KEY (MaLoaiPhong) REFERENCES LOAIPHONG(MaLoaiPhong)
);

-- =================================================================
-- 5. TẠO BẢNG HINHANH_PHONG (RoomImages)
-- =================================================================
CREATE TABLE HINHANH_PHONG (
    MaHinh INT IDENTITY(1,1) PRIMARY KEY,
    MaLoaiPhong VARCHAR(10) NOT NULL,
    LinkHinh NVARCHAR(255) NOT NULL,
    GhiChu NVARCHAR(255),
    FOREIGN KEY (MaLoaiPhong) REFERENCES LOAIPHONG(MaLoaiPhong)
);

-- =================================================================
-- 6. TẠO BẢNG DICHVU (Service)
-- =================================================================
CREATE TABLE DICHVU (
    MaDV VARCHAR(10) PRIMARY KEY,
    TenDV NVARCHAR(50) NOT NULL,
    GiaDV DECIMAL(18,2) NOT NULL,
    DonVi NVARCHAR(20) NOT NULL,
    MoTa NVARCHAR(500)
);

-- =================================================================
-- 7. TẠO BẢNG DATPHONG (Booking)
-- =================================================================
CREATE TABLE DATPHONG (
    MaDatPhong VARCHAR(10) PRIMARY KEY,
    MaKH VARCHAR(10) NOT NULL,
    MaPhong VARCHAR(10) NOT NULL,
    NgayDat DATETIME NOT NULL DEFAULT GETDATE(),
    NgayCheckIn DATETIME NOT NULL,
    NgayCheckOut DATETIME NOT NULL,
    SoNguoi INT NOT NULL,
    TrangThai NVARCHAR(50) NOT NULL DEFAULT N'Đã check-in',
    GhiChu NVARCHAR(500),
    FOREIGN KEY (MaKH) REFERENCES KHACHHANG(MaKH),
    FOREIGN KEY (MaPhong) REFERENCES PHONG(MaPhong),
    CHECK (NgayCheckOut >= NgayCheckIn)
);

-- =================================================================
-- 8. TẠO BẢNG SUDUNGDICHVU (ServiceUsage)
-- =================================================================
CREATE TABLE SUDUNGDICHVU (
    MaSuDungDV VARCHAR(10) PRIMARY KEY,
    MaDatPhong VARCHAR(10) NOT NULL,
    MaDV VARCHAR(10) NOT NULL,
    SoLuong INT NOT NULL DEFAULT 1,
    NgaySuDung DATETIME NOT NULL DEFAULT GETDATE(),
    GhiChu NVARCHAR(500),
    FOREIGN KEY (MaDatPhong) REFERENCES DATPHONG(MaDatPhong),
    FOREIGN KEY (MaDV) REFERENCES DICHVU(MaDV),
    CHECK (SoLuong > 0)
);

-- =================================================================
-- 9. TẠO BẢNG HOADON (Bill)
-- =================================================================
CREATE TABLE HOADON (
    MaHD VARCHAR(10) PRIMARY KEY,
    MaDatPhong VARCHAR(10) NOT NULL,
    NgayLap DATETIME NOT NULL DEFAULT GETDATE(),
    TongTienPhong DECIMAL(18,2) NOT NULL DEFAULT 0,
    TongTienDV DECIMAL(18,2) NOT NULL DEFAULT 0,
    TongCong DECIMAL(18,2) NOT NULL DEFAULT 0,
    MaNguoiLap VARCHAR(10) NOT NULL,
    TrangThai VARCHAR(20) NOT NULL DEFAULT N'Chưa thanh toán',
    FOREIGN KEY (MaDatPhong) REFERENCES DATPHONG(MaDatPhong),
    FOREIGN KEY (MaNguoiLap) REFERENCES NGUOIDUNG(MaNguoiDung),
    CHECK (TongTienPhong >= 0),
    CHECK (TongTienDV >= 0),
    CHECK (TongCong >= 0)
);

-- =================================================================
-- TẠO CÁC INDEX ĐỂ TỐI ƯU HIỆU SUẤT
-- =================================================================

-- Index cho bảng PHONG
CREATE INDEX IX_PHONG_TrangThai ON PHONG(TrangThai);
CREATE INDEX IX_PHONG_Tang ON PHONG(Tang);

-- Index cho bảng DATPHONG
CREATE INDEX IX_DATPHONG_NgayCheckIn ON DATPHONG(NgayCheckIn);
CREATE INDEX IX_DATPHONG_NgayCheckOut ON DATPHONG(NgayCheckOut);
CREATE INDEX IX_DATPHONG_TrangThai ON DATPHONG(TrangThai);

-- Index cho bảng HOADON
CREATE INDEX IX_HOADON_NgayLap ON HOADON(NgayLap);
CREATE INDEX IX_HOADON_TrangThai ON HOADON(TrangThai);

-- =================================================================
-- THÊM DỮ LIỆU MẪU
-- =================================================================


-- Thêm dữ liệu mẫu cho bảng NGUOIDUNG
INSERT INTO NGUOIDUNG (MaNguoiDung, TenDangNhap, MatKhau, HoTen, Email, SDT) VALUES
('ND001', 'admin', '123456', N'Nguyễn Văn Admin', 'admin@hotel.com', '0901234567'),
('ND002', 'staff1', '123456', N'Trần Thị Nhân Viên', 'staff1@hotel.com', '0912345678'),
('ND003', 'staff2', '123456', N'Lê Văn Nhân Viên', 'staff2@hotel.com', '0923456789');

-- Thêm dữ liệu mẫu cho bảng KHACHHANG
INSERT INTO KHACHHANG (MaKH, HoTen, CCCD, SDT, Email, DiaChi) VALUES
('KH001', N'Phạm Văn Khách', '001234567890', '0934567890', 'khach1@gmail.com', N'123 Nguyễn Huệ, Q1, TP.HCM'),
('KH002', N'Nguyễn Thị Khách', '002345678901', '0945678901', 'khach2@gmail.com', N'456 Lê Lợi, Q1, TP.HCM'),
('KH003', N'Trần Văn Khách', '003456789012', '0956789012', 'khach3@gmail.com', N'789 Lê Lai, Q1, TP.HCM');

-- Thêm dữ liệu mẫu cho bảng LOAIPHONG
INSERT INTO LOAIPHONG (MaLoaiPhong, TenLoaiPhong, GiaPhong, GiaCaoDiem, SoNguoiToiDa, DienTich, [View], TienNghi, MoTa) VALUES
('LP001', N'Phòng Standard', 500000, 600000, 2, 25, N'Phố', N'TV, Tủ lạnh, Điều hòa', N'Phòng tiêu chuẩn thoải mái'),
('LP002', N'Phòng Deluxe', 800000, 1000000, 3, 35, N'Biển', N'TV, Tủ lạnh, Điều hòa, Bồn tắm', N'Phòng cao cấp view biển'),
('LP003', N'Phòng Suite', 1200000, 1500000, 4, 50, N'Biển', N'TV, Tủ lạnh, Điều hòa, Bồn tắm, Phòng khách', N'Phòng suite sang trọng');

-- Thêm dữ liệu mẫu cho bảng PHONG
INSERT INTO PHONG (MaPhong, SoPhong, MaLoaiPhong, TrangThai, Tang) VALUES
('P001', '101', 'LP001', N'Trống', 1),
('P002', '201', 'LP002', N'Trống', 2),
('P003', '301', 'LP003', N'Trống', 3);

-- Thêm dữ liệu mẫu cho bảng HINHANH_PHONG
INSERT INTO HINHANH_PHONG (MaLoaiPhong, LinkHinh, GhiChu) VALUES
('LP001', '/images/rooms/standard/room1.jpg', N'Ảnh phòng standard'),
('LP002', '/images/rooms/deluxe/room1.jpg', N'Ảnh phòng deluxe'),
('LP003', '/images/rooms/suite/room1.jpg', N'Ảnh phòng suite');

-- Thêm dữ liệu mẫu cho bảng DICHVU
INSERT INTO DICHVU (MaDV, TenDV, GiaDV, DonVi, MoTa) VALUES
('DV001', N'Giặt ủi', 50000, N'Kg', N'Dịch vụ giặt ủi quần áo'),
('DV002', N'Spa', 500000, N'Giờ', N'Dịch vụ massage, spa'),
('DV003', N'Ăn sáng', 150000, N'Suất', N'Buffet sáng');

-- Thêm dữ liệu mẫu cho bảng DATPHONG
INSERT INTO DATPHONG (MaDatPhong, MaKH, MaPhong, NgayDat, NgayCheckIn, NgayCheckOut, SoNguoi, TrangThai, GhiChu) VALUES
('DP001', 'KH001', 'P001', '2024-03-15', '2024-03-20', '2024-03-22', 2, N'Đã đặt', NULL),
('DP002', 'KH002', 'P002', '2024-03-15', '2024-03-21', '2024-03-23', 2, N'Đã đặt', NULL),
('DP003', 'KH003', 'P003', '2024-03-15', '2024-03-22', '2024-03-24', 3, N'Đã đặt', NULL);

-- Thêm dữ liệu mẫu cho bảng SUDUNGDICHVU
INSERT INTO SUDUNGDICHVU (MaSuDungDV, MaDatPhong, MaDV, SoLuong, NgaySuDung, GhiChu) VALUES
('SDDV001', 'DP001', 'DV001', 2, '2024-03-20', N'Giặt ủi 2kg'),
('SDDV002', 'DP002', 'DV002', 1, '2024-03-21', N'Spa 1 giờ'),
('SDDV003', 'DP003', 'DV003', 3, '2024-03-22', N'Ăn sáng 3 suất');

-- Thêm dữ liệu mẫu cho bảng HOADON
INSERT INTO HOADON (MaHD, MaDatPhong, NgayLap, TongTienPhong, TongTienDV, TongCong, MaNguoiLap, TrangThai) VALUES
('HD001', 'DP001', '2024-03-22', 1000000, 100000, 1100000, 'ND001', N'Đã thanh toán'),
('HD002', 'DP002', '2024-03-23', 1600000, 500000, 2100000, 'ND002', N'Đã thanh toán'),
('HD003', 'DP003', '2024-03-24', 2400000, 450000, 2850000, 'ND003', N'Chưa thanh toán');



PRINT N'✅ Tạo cơ sở dữ liệu thành công!';
PRINT N'📊 Đã tạo 9 bảng với đầy đủ ràng buộc và dữ liệu mẫu.';
GO

-- =================================================================
-- SCRIPT CẬP NHẬT CONSTRAINT (Chạy nếu database đã tồn tại)
-- =================================================================

-- Cập nhật CHECK constraint cho bảng DATPHONG nếu đã tồn tại
IF EXISTS (SELECT * FROM sys.check_constraints WHERE name = 'CK_DATPHONG__4D94879B')
BEGIN
    ALTER TABLE DATPHONG DROP CONSTRAINT CK_DATPHONG__4D94879B;
    ALTER TABLE DATPHONG ADD CONSTRAINT CK_DATPHONG_NgayCheckOut CHECK (NgayCheckOut >= NgayCheckIn);
    PRINT N'✅ Đã cập nhật CHECK constraint cho bảng DATPHONG';
END
ELSE IF EXISTS (SELECT * FROM sys.check_constraints WHERE name LIKE '%DATPHONG%' AND definition LIKE '%NgayCheckOut%')
BEGIN
    DECLARE @constraint_name NVARCHAR(128);
    SELECT @constraint_name = name FROM sys.check_constraints WHERE name LIKE '%DATPHONG%' AND definition LIKE '%NgayCheckOut%';
    
    EXEC('ALTER TABLE DATPHONG DROP CONSTRAINT ' + @constraint_name);
    ALTER TABLE DATPHONG ADD CONSTRAINT CK_DATPHONG_NgayCheckOut CHECK (NgayCheckOut >= NgayCheckIn);
    PRINT N'✅ Đã cập nhật CHECK constraint cho bảng DATPHONG';
END
ELSE
BEGIN
    PRINT N'ℹ️ Không tìm thấy CHECK constraint cần cập nhật';
END
GO