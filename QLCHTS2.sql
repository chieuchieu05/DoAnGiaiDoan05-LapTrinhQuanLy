USE QLCHTS;

--Xoá d? li?u b?ng c? 
DELETE FROM CHITIETHOADON;
DELETE FROM HOADON;


DELETE FROM CHITIETPHIEUNHAP;
DELETE FROM PHIEUNHAP;

DELETE FROM SANPHAM;
DELETE FROM LOAISANPHAM;
DELETE FROM NGUYENLIEU;
DELETE FROM CONGTHUC;

DELETE FROM NHACUNGCAP;
DELETE FROM KHACHHANG;
DELETE FROM NHANVIEN;

--
-- CHITIETHOADON
IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'CHITIETHOADON' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('CHITIETHOADON', RESEED, 0);

-- HOADON
IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'HOADON' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('HOADON', RESEED, 0);

-- CHITIETPHIEUNHAP
IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'CHITIETPHIEUNHAP' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('CHITIETPHIEUNHAP', RESEED, 0);

-- PHIEUNHAP
IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'PHIEUNHAP' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('PHIEUNHAP', RESEED, 0);

-- SANPHAM
IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'SANPHAM' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('SANPHAM', RESEED, 0);

-- NGUYENLIEU
IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'NGUYENLIEU' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('NGUYENLIEU', RESEED, 0);

-- CONGTHUC
IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'CONGTHUC' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('CONGTHUC', RESEED, 0);

-- NHACUNGCAP
IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'NHACUNGCAP' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('NHACUNGCAP', RESEED, 0);

-- NHANVIEN
IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'NHANVIEN' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('NHANVIEN', RESEED, 0);

-- KHACHHANG
IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'KHACHHANG' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('KHACHHANG', RESEED, 0);

-- Chèn d? li?u b?ng NHANVIEN
INSERT INTO NHANVIEN(TenNV, DiaChiNV, SDTNV, CCCD, TenDangNhap, MatKhau, VaiTro) VALUES
(N'Phan Lê Vi Thanh', 'TP HCM', '0386115115', '123456789', 'thanh01', '$2a$11$8p6wYNZiZk1KZhM0MZLThe4uO4X7ZdhPQzZP.46LNiW2CuHdSKXju', 1),
(N'Lê Th? Thu Di?m', '??ng Nai', '0123123123', '112233449', 'diem01', '$2a$11$pAnhlhUJK8eGXGmyksxHYupfsmSAtvLJFJgL4o3/ik3EjHu7ft.sq', 0);

INSERT INTO KHACHHANG(TenKH, DiaChiKH, SDTKH, EmailKH, SoTaiKhoanKH) VALUES
(N'Tr?n Kh?i My', '??ng Nai', '0987987987', 'my@gmail.com', '111222111222'),
(N'Kelvin Khánh', 'TP HCM', '0986986986', 'khanhchongmy@gmail.com', '222111222111'),
(N'Nguy?n Ki?u C?m Th?', '??ng Tháp', '0935935935', 'puka@gmail.com', '333222333222'),
(N'Gin Tu?n Ki?t', 'TP HCM', '0124124124', 'kietchongtho@gmail.com', '444555444555');

SET IDENTITY_INSERT LoaiSanPham ON
INSERT INTO LOAISANPHAM (ID, TenLoaiSP) VALUES
(1, 'TRASUA'),
(2, 'TRATRAICAY'),
(3, 'TOPPING'),
(4, 'BANH');
SET IDENTITY_INSERT LoaiSanPham OFF

INSERT INTO SANPHAM(TenSP, LoaiSanPhamID, Size, SoLuong, Gia, TrangThaiSP, HinhAnh)VALUES
-- TRÀ S?A (ID = 1)
(N'Trà s?a truy?n th?ng', 1, 'S', NULL, 20000, N'Còn bán', 'trasuatruyenthong.jpg'),
(N'Trà s?a truy?n th?ng', 1, 'M', NULL, 25000, N'Còn bán', 'trasuatruyenthong.jpg'),
(N'Trà s?a truy?n th?ng', 1, 'L', NULL, 30000, N'Còn bán', 'trasuatruyenthong.jpg'),
(N'Trà s?a matcha', 1, 'S', NULL, 22000, N'Còn bán', 'trasuamatcha.jpg'),
-- TRÀ TRÁI CÂY (ID = 2)
(N'Trà ?ào cam s?', 2, 'S', NULL, 25000, N'Còn bán', 'tradaocamsa.jpg'),
(N'Trà ?ào cam s?', 2, 'M', NULL, 30000, N'Còn bán', 'tradaocamsa.jpg'),
-- TOPPING (ID = 3)
(N'Trân châu ?en', 3, NULL, 1, 5000, N'Còn bán', 'tranchauden.jpg'),
(N'Trân châu tr?ng', 3, NULL, 1, 5000, N'Còn bán', 'tranchautrang.jpg'),
(N'Th?ch phô mai', 3, NULL, 1, 7000, N'Còn bán', 'thachphomai.jpg'),
-- BÁNH (ID = 4)
(N'Bánh su kem', 4, NULL, 1, 15000, N'Còn bán', 'banhsukem.jpg'),
(N'Bánh tiramisu', 4, NULL, 1, 25000, N'Còn bán', 'banhtiramisu.jpg');

INSERT INTO NHACUNGCAP(TenNCC, DiaChiNCC, SDTNCC, EmailNCC) VALUES
(N'Công ty Th?c Ph?m AP', 'Long An', '023423424', 'apfood@gmail.com'),
(N'Shop gia d?ng ShinSu', 'An Giang', '0975975975', 'shinshu@gmail.com');

INSERT INTO HOADON (NhanVienID, KhachHangID, NgayLap,TongTien ) VALUES 
(1, 1, '2026-03-22',0),
(2, 2, '2026-03-25',0);

INSERT INTO CHITIETHOADON (HoaDonID, SanPhamID, SoLuong, DonGia, ThanhTien) VALUES
(1, 1, 2, 20000, 40000),
(1, 2, 1, 25000, 25000),
(2, 1, 3, 20000, 60000),
(2, 3, 2, 30000, 60000);

UPDATE HOADON
SET TongTien = (
    SELECT SUM(ThanhTien)
    FROM CHITIETHOADON
    WHERE HoaDonID = HoaDon.ID
);

SELECT * FROM NHANVIEN;
SELECT * FROM SANPHAM;
SELECT * FROM LOAISANPHAM;
SELECT * FROM HOADON;
SELECT * FROM CHITIETHOADON;




