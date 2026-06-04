IF EXISTS (SELECT name FROM sys.databases WHERE name = N'QuanLyThuVien')
BEGIN
    DROP DATABASE QuanLyThuVien;
END
GO
-- Tạo database
CREATE DATABASE QuanLyThuVien;
GO
USE QuanLyThuVien;
GO

-- Bảng Vai trò
CREATE TABLE VaiTro (
    ma_vt INT PRIMARY KEY IDENTITY(1,1),
    ten_vt NVARCHAR(50) NOT NULL  
);

-- Bảng Người dùng
CREATE TABLE NguoiDung (
    ma_nd INT PRIMARY KEY IDENTITY(1,1),
    username NVARCHAR(50) UNIQUE NOT NULL,
    password NVARCHAR(255) NOT NULL,
    ho_ten NVARCHAR(100) NOT NULL,
    email NVARCHAR(100),
    sdt NVARCHAR(20),
    ma_vt INT NOT NULL,
    FOREIGN KEY (ma_vt) REFERENCES VaiTro(ma_vt)
);

-- Bảng Sinh viên
CREATE TABLE SinhVien (
    ma_sv INT PRIMARY KEY IDENTITY(1,1),
    ma_nd INT NOT NULL,
    lop NVARCHAR(50),
    khoa NVARCHAR(100),
    ngay_sinh DATE,
    dia_chi NVARCHAR(200),
    FOREIGN KEY (ma_nd) REFERENCES NguoiDung(ma_nd)
);

-- Bảng Thủ thư
CREATE TABLE ThuThu (
    ma_tt INT PRIMARY KEY IDENTITY(1,1),
    ma_nd INT NOT NULL,
    chuc_vu NVARCHAR(100),
    ca_truc NVARCHAR(50),
    FOREIGN KEY (ma_nd) REFERENCES NguoiDung(ma_nd)
);

-- Bảng Thể loại
CREATE TABLE TheLoai (
    ma_tl INT PRIMARY KEY IDENTITY(1,1),
    ten_tl NVARCHAR(100) NOT NULL
);

-- Bảng Tác giả
CREATE TABLE TacGia (
    ma_tgia INT PRIMARY KEY IDENTITY(1,1),
    ten_tgia NVARCHAR(100) NOT NULL
);

-- Bảng Nhà xuất bản
CREATE TABLE NhaXuatBan (
    ma_nxb INT PRIMARY KEY IDENTITY(1,1),
    ten_nxb NVARCHAR(100) NOT NULL
);

-- Bảng Kho sách
CREATE TABLE KhoSach (
    ma_kho INT PRIMARY KEY IDENTITY(1,1),
    vi_tri NVARCHAR(100) NOT NULL
);

-- Bảng Sách
CREATE TABLE Sach (
    ma_sach INT PRIMARY KEY IDENTITY(1,1),
    ten_sach NVARCHAR(200) NOT NULL,
    nam_xuat_ban INT,
    so_luong INT NOT NULL,
    ma_tl INT,
    ma_tgia INT,
    ma_nxb INT,
    ma_kho INT,
    FOREIGN KEY (ma_tl) REFERENCES TheLoai(ma_tl),
    FOREIGN KEY (ma_tgia) REFERENCES TacGia(ma_tgia),
    FOREIGN KEY (ma_nxb) REFERENCES NhaXuatBan(ma_nxb),
    FOREIGN KEY (ma_kho) REFERENCES KhoSach(ma_kho)
);

-- Bảng Phiếu mượn
CREATE TABLE PhieuMuon (
    ma_pm INT PRIMARY KEY IDENTITY(1,1),
    ma_nd INT NOT NULL,
    ngay_muon DATE NOT NULL,
    ngay_hen_tra DATE NOT NULL,
    trang_thai NVARCHAR(50) CHECK (trang_thai IN (N'Đang mượn', N'Đã trả')),
    FOREIGN KEY (ma_nd) REFERENCES NguoiDung(ma_nd)
);

-- Bảng Chi tiết phiếu mượn
CREATE TABLE ChiTietPhieuMuon (
    ma_pm INT NOT NULL,
    ma_sach INT NOT NULL,
    ngay_tra_thuc_te DATE,
    so_lan_gia_han INT DEFAULT 0,
    PRIMARY KEY (ma_pm, ma_sach),
    FOREIGN KEY (ma_pm) REFERENCES PhieuMuon(ma_pm),
    FOREIGN KEY (ma_sach) REFERENCES Sach(ma_sach)
);

-- Bảng Đặt chỗ
CREATE TABLE DatCho (
    ma_dc INT PRIMARY KEY IDENTITY(1,1),
    ma_sach INT NOT NULL,
    ma_nd INT NOT NULL,
    ngay_dat DATE NOT NULL,
    trang_thai NVARCHAR(50) CHECK (trang_thai IN (N'Đã đặt', N'Đã hủy', N'Đã mượn')),
    FOREIGN KEY (ma_sach) REFERENCES Sach(ma_sach),
    FOREIGN KEY (ma_nd) REFERENCES NguoiDung(ma_nd)
);

-- Bảng Hình thức xử lý
CREATE TABLE HinhThucXuLy (
    ma_htxl INT PRIMARY KEY IDENTITY(1,1),
    ten_htxl NVARCHAR(100) NOT NULL
);

-- Bảng Vi phạm
CREATE TABLE ViPham (
    ma_vp INT PRIMARY KEY IDENTITY(1,1),
    ma_pm INT NOT NULL,
    noi_dung NVARCHAR(255),
    muc_phat DECIMAL(10,2),
    ma_htxl INT,
    FOREIGN KEY (ma_pm) REFERENCES PhieuMuon(ma_pm),
    FOREIGN KEY (ma_htxl) REFERENCES HinhThucXuLy(ma_htxl)
);-- Tạo database

CREATE TABLE AuditLog (
    log_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT NULL,               -- Người thao tác (nếu biết)
    table_name NVARCHAR(100),       -- Bảng bị tác động
    action NVARCHAR(10),            -- INSERT / UPDATE / DELETE
    old_data NVARCHAR(MAX) NULL,    -- Dữ liệu cũ (nếu có)
    new_data NVARCHAR(MAX) NULL,    -- Dữ liệu mới (nếu có)
    action_time DATETIME DEFAULT GETDATE()
);
-- Bảng Biên bản vi phạm (chi tiết lịch sử xử lý)
CREATE TABLE BienBanViPham (
	ma_bb INT PRIMARY KEY IDENTITY(1,1),
	ma_vp INT NOT NULL,
	ma_tt INT NOT NULL, -- người lập biên bản (thủ thư)
	ngay_lap DATE NOT NULL DEFAULT GETDATE(),
	ghi_chu NVARCHAR(500),
	FOREIGN KEY (ma_vp) REFERENCES ViPham(ma_vp),
	FOREIGN KEY (ma_tt) REFERENCES ThuThu(ma_tt)
);

-- tạo dữ liệu mẫu
-- -- ==== 1. Vai trò ====
INSERT INTO VaiTro (ten_vt, role_name) VALUES
(N'Quản trị', 'role_admin'),
(N'Thủ thư', 'role_librarian'),
(N'Sinh viên', 'role_student');


-- ==== 2. Người dùng ====
INSERT INTO NguoiDung (username, password, ho_ten, email, sdt, ma_vt) VALUES
 (N'admin',   N'123456', N'Nguyễn Quản Trị', N'admin@lib.com',  N'0909000001', 1),
 (N'thuthu1', N'123456', N'Lê Thủ Thư',      N'thuthu@lib.com', N'0909000002', 2),
 (N'sv001',   N'123456', N'Trần Sinh Viên',  N'sv001@sv.com',   N'0909000003', 3),
 (N'sv002',   N'123456', N'Phạm Học Viên',   N'sv002@sv.com',   N'0909000004', 3);

-- ==== 3. Sinh viên ====
INSERT INTO SinhVien (ma_nd, lop, khoa, ngay_sinh, dia_chi) VALUES
 (3, N'CTK45', N'Công nghệ thông tin', '2004-01-15', N'Q.1, TP.HCM'),
 (4, N'CTK46', N'Điện tử viễn thông',  '2004-05-20', N'Q.3, TP.HCM');

-- ==== 4. Thủ thư ====
INSERT INTO ThuThu (ma_nd, chuc_vu, ca_truc) VALUES
 (2, N'Thủ thư chính', N'Ca sáng');

-- ==== 5. Thể loại ====
INSERT INTO TheLoai (ten_tl) VALUES
 (N'Công nghệ'), (N'Văn học'), (N'Khoa học').(N'Công nghệ thông tin'),
(N'Kinh tế'),
(N'Văn học'),
(N'Tâm lý'),
(N'Lịch sử'),
(N'Giáo trình');

-- ==== 6. Tác giả ====
INSERT INTO TacGia (ten_tgia) VALUES
 (N'Nguyễn Nhật Ánh'),
 (N'Trịnh Xuân Thuận'),
 (N'Donald Knuth'),
 (N'Nguyễn Nhật Ánh'),
(N'Herbert Schildt'),
(N'Paul Krugman'),
(N'Nam Cao'),
(N'Tô Hoài'),
(N'J. K. Rowling'),
(N'George Orwell'),
(N'Victor Hugo'),
(N'Trần Đan Thư'),
(N'Donald E. Knuth'),
(N'Andrew Tanenbaum'),
(N'N. Gregory Mankiw'),
(N'Adam Smith'),
(N'Joseph Stiglitz'),
(N'Trần Ngọc Thêm'),
(N'Nguyễn Văn Tuấn'),
(N'Harper Lee'),
(N'Ernest Hemingway'),
(N'Leo Tolstoy'),
(N'Fyodor Dostoevsky'),
(N'Gabriel García Márquez'),
(N'Mark Twain'),
(N'Jane Austen'),
(N'Franz Kafka'),
(N'Nguyễn Nhật Chiêu'),
(N'Nguyễn Duy Cần'),
(N'Nguyễn Huy Thiệp'),
(N'Nguyễn Minh Châu'),
(N'Ngô Tất Tố'),
(N'Ian Goodfellow'),
(N'Richard A. Brealey'),
(N'Charles T. Horngren'),
(N'Philip Kotler'),
(N'Michael E. Porter'),
(N'Zvi Bodie'),
(N'Nguyễn Du'),
(N'Nguyễn Tuân'),
(N'Phùng Quán'),
(N'Nguyễn Ngọc Anh'),
(N'Abraham Maslow'),
(N'Dale Carnegie'),
(N'Daniel Kahneman'),
(N'Daniel Goleman'),
(N'Nguyễn Khắc Viện'),
(N'Jared Diamond'),
(N'Yuval Noah Harari'),
(N'Antony Beevor'),
(N'Will Durant'),
(N'Bộ Giáo dục và Đào tạo');

-- ==== 7. Nhà xuất bản ====
INSERT INTO NhaXuatBan (ten_nxb) VALUES
 (N'NXB Trẻ'),
 (N'NXB Giáo Dục'),
 (N'NXB Khoa Học'),
 (N'NXB Trẻ'),
(N'NXB Giáo dục'),
(N'NXB Thống kê'),
(N'NXB Lao động'),
(N'NXB Văn hóa'),
(N'NXB Khoa học và Kỹ thuật');

-- ==== 8. Kho sách ====
INSERT INTO KhoSach (vi_tri) VALUES
 (N'Tầng 1 - Khu A'),
 (N'Tầng 2 - Khu B');

-- ==== 9. Sách ====
INSERT INTO Sach (ten_sach, nam_xuat_ban, so_luong, ma_tl, ma_tgia, ma_nxb, ma_kho) VALUES
 (N'Lập trình C nâng cao', 2022, 10, 1, 3, 3, 1),
 (N'Du hành vào vũ trụ',   2019,  5, 3, 2, 3, 2),
 (N'Mắt biếc',            2018,  7, 2, 1, 1, 1),
 (N'Java Cơ bản', 2020, 10, 1, 2, 2, 1, 1),
(N'Kinh tế vi mô', 2019, 5, 2, 12, 3, 2, 2),
(N'Mắt Biếc', 2005, 3, 3, 1, 1, 1, 3),
(N'Lập trình C++ cơ bản', 2018, 7, 1, 2, 2, 1, 4),
(N'Cấu trúc dữ liệu và giải thuật', 2021, 12, 1, 10, 1, 2, 5),
(N'Thiết kế web với HTML & CSS', 2020, 8, 1, 9, 3, 2, 6),
(N'Cơ sở dữ liệu SQL Server', 2022, 5, 1, 9, 6, 1, 7),
(N'Machine Learning nhập môn', 2023, 6, 1, 30, 5, 2, 8),
(N'Tài chính doanh nghiệp', 2019, 10, 2, 31, 2, 1, 9),
(N'Nguyên lý kế toán', 2017, 9, 2, 32, 5, 2, 10),
(N'Marketing căn bản', 2021, 15, 2, 33, 4, 1, 11),
(N'Quản trị chiến lược', 2018, 4, 2, 34, 1, 2, 12),
(N'Phân tích đầu tư chứng khoán', 2020, 6, 2, 35, 6, 1, 13),
(N'Chí Phèo', 2000, 3, 3, 4, 1, 2, 14),
(N'Truyện Kiều', 1998, 2, 3, 36, 2, 1, 15),
(N'Người lái đò sông Đà', 2005, 4, 3, 37, 3, 2, 16),
(N'Tắt đèn', 1995, 6, 3, 29, 4, 1, 17),
(N'Tuổi thơ dữ dội', 2010, 7, 3, 38, 6, 2, 18),
(N'Tâm lý học đại cương', 2012, 5, 4, 39, 4, 1, 19),
(N'Thuyết động lực', 2015, 3, 4, 40, 5, 2, 20),
(N'Nghệ thuật giao tiếp', 2020, 9, 4, 41, 6, 1, 21),
(N'Tâm lý học hành vi', 2018, 4, 4, 42, 3, 2, 22),
(N'Ứng dụng tâm lý trong quản trị', 2021, 8, 4, 43, 2, 1, 23),
(N'Lịch sử Việt Nam hiện đại', 2019, 6, 5, 44, 5, 2, 24),
(N'Thiên tài và sự sụp đổ đế chế', 2017, 4, 5, 45, 6, 1, 25),
(N'Lược sử loài người', 2018, 10, 5, 46, 3, 2, 26),
(N'Chiến tranh thế giới thứ hai', 2016, 5, 5, 47, 2, 1, 27),
(N'Đại cương lịch sử văn minh', 2013, 7, 5, 48, 1, 2, 28),
(N'Sách giáo khoa Toán 12', 2020, 20, 6, 49, 2, 1, 29),
(N'Sách giáo khoa Vật lý 11', 2019, 15, 6, 49, 3, 2, 30),
(N'Sách giáo khoa Hóa học 10', 2021, 18, 6, 49, 4, 1, 31),
(N'Sách giáo khoa Sinh học 12', 2018, 12, 6, 49, 5, 2, 32),
(N'Sách giáo khoa Ngữ văn 9', 2017, 14, 6, 49, 6, 1, 33),
(N'Ngày xưa có một chuyện tình', 2016, 15, 3, 1, 1, 2, 35),
(NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ==== 10. Phiếu mượn ====
INSERT INTO PhieuMuon (ma_nd, ngay_muon, ngay_hen_tra, trang_thai) VALUES
 (3, '2025-09-01', '2025-09-15', N'Đang mượn'),
 (4, '2025-08-20', '2025-09-05', N'Đã trả');

-- ==== 11. Chi tiết phiếu mượn ====
INSERT INTO ChiTietPhieuMuon (ma_pm, ma_sach, ngay_tra_thuc_te, so_lan_gia_han) VALUES
 (1, 1, NULL, 0),
 (2, 3, '2025-09-04', 1);

-- ==== 12. Đặt chỗ ====
INSERT INTO DatCho (ma_sach, ma_nd, ngay_dat, trang_thai) VALUES
 (2, 3, '2025-09-10', N'Đã đặt'),
 (1, 4, '2025-09-12', N'Đã hủy');

-- ==== 13. Hình thức xử lý ====
INSERT INTO HinhThucXuLy (ten_htxl) VALUES
 (N'Phạt tiền'),
 (N'Cảnh cáo');

-- ==== 14. Vi phạm ====
INSERT INTO ViPham (ma_pm, noi_dung, muc_phat, ma_htxl) VALUES
 (2, N'Tráo bìa sách', 50000, 1);
--
-- tạo cá database roles, views, triggers, stored procedures
USE QuanLyThuVien;
GO

-- 1. Tạo Database Roles
CREATE ROLE Role_SinhVien;
CREATE ROLE Role_ThuThu;
GO

-- 2. Tạo Table-Valued Functions để hạn chế dữ liệu
-- Đảm bảo drop trước khi tạo để tránh lỗi khi chạy nhiều lần
DROP FUNCTION IF EXISTS FN_PhieuMuon_SinhVien;
DROP FUNCTION IF EXISTS FN_PhieuMuon_ThuThu;
DROP FUNCTION IF EXISTS FN_ThongTinSinhVien;
GO

-- Function cho Sinh viên: Chỉ xem phiếu mượn của chính mình
CREATE FUNCTION FN_PhieuMuon_SinhVien()
RETURNS TABLE
AS
RETURN
(
    SELECT pm.ma_pm, pm.ma_nd, pm.ngay_muon, pm.ngay_hen_tra, pm.trang_thai,
           ct.ma_sach, ct.ngay_tra_thuc_te, ct.so_lan_gia_han
    FROM PhieuMuon pm
    INNER JOIN ChiTietPhieuMuon ct ON pm.ma_pm = ct.ma_pm
    INNER JOIN NguoiDung nd ON pm.ma_nd = nd.ma_nd
    WHERE nd.ma_vt = 3 -- Chỉ hiển thị phiếu mượn của sinh viên
);
GO

-- Function cho Thủ thư: Xem tất cả phiếu mượn để xác nhận
CREATE FUNCTION FN_PhieuMuon_ThuThu()
RETURNS TABLE
AS
RETURN
(
    SELECT pm.ma_pm, pm.ma_nd, pm.ngay_muon, pm.ngay_hen_tra, pm.trang_thai,
           ct.ma_sach, ct.ngay_tra_thuc_te, ct.so_lan_gia_han,
           s.ten_sach, s.so_luong
    FROM PhieuMuon pm
    INNER JOIN ChiTietPhieuMuon ct ON pm.ma_pm = ct.ma_pm
    INNER JOIN Sach s ON ct.ma_sach = s.ma_sach
);
GO

-- Function cho Thông tin sinh viên: Hiển thị thông tin chi tiết của sinh viên
CREATE FUNCTION FN_ThongTinSinhVien()
RETURNS TABLE
AS
RETURN
(
    SELECT 
        nd.ma_nd,
        nd.username,
        nd.ho_ten,
        nd.email,
        nd.sdt,
        sv.ma_sv,
        sv.lop,
        sv.khoa,
        sv.ngay_sinh,
        sv.dia_chi,
        vt.ten_vt
    FROM NguoiDung nd
    INNER JOIN SinhVien sv ON nd.ma_nd = sv.ma_nd
    INNER JOIN VaiTro vt ON nd.ma_vt = vt.ma_vt
    WHERE nd.ma_vt = 3 -- Chỉ hiển thị sinh viên
);
GO



-- 3. Tạo Triggers (CHỈ GIỮ LẠI 2 TRIGGERS CẦN THIẾT)
-- Trigger tự động giảm số lượng sách khi mượn (insert vào ChiTietPhieuMuon và trang_thai = 'Đang mượn')
CREATE TRIGGER TRG_MuonSach_GiamSoLuong
ON ChiTietPhieuMuon
AFTER INSERT
AS
BEGIN
    DECLARE @ma_sach INT, @ma_pm INT;
    SELECT @ma_sach = i.ma_sach, @ma_pm = i.ma_pm FROM inserted i;
    
    IF EXISTS (SELECT 1 FROM PhieuMuon WHERE ma_pm = @ma_pm AND trang_thai = N'Đang mượn')
    BEGIN
        UPDATE Sach
        SET so_luong = so_luong - 1
        WHERE ma_sach = @ma_sach AND so_luong > 0;
        
        IF @@ROWCOUNT = 0
        BEGIN
            RAISERROR (N'Không còn sách để mượn', 16, 1);
            ROLLBACK TRANSACTION;
        END
    END
END;
GO

-- Trigger tự động tăng số lượng sách khi trả (update ngay_tra_thuc_te và trang_thai = 'Đã trả')
CREATE TRIGGER TRG_TraSach_TangSoLuong
ON ChiTietPhieuMuon
AFTER UPDATE
AS
BEGIN
    IF UPDATE(ngay_tra_thuc_te)
    BEGIN
        DECLARE @ma_sach INT, @ma_pm INT;
        SELECT @ma_sach = i.ma_sach, @ma_pm = i.ma_pm FROM inserted i;
        
        IF EXISTS (SELECT 1 FROM PhieuMuon WHERE ma_pm = @ma_pm AND trang_thai = N'Đã trả')
        BEGIN
            UPDATE Sach
            SET so_luong = so_luong + 1
            WHERE ma_sach = @ma_sach;
        END
    END
END;
GO


-- 4. Tạo Stored Procedures
-- Drop trước khi tạo để hỗ trợ chạy nhiều lần
DROP PROCEDURE IF EXISTS SP_SinhVien_MuonSach;
DROP PROCEDURE IF EXISTS SP_SinhVien_TraSach;
DROP PROCEDURE IF EXISTS SP_ThuThu_XacNhanMuon;
DROP PROCEDURE IF EXISTS SP_ThuThu_XacNhanTra;
DROP PROCEDURE IF EXISTS SP_ThuThu_GiaHan;
GO

-- Proc cho Sinh viên: Tạo phiếu mượn (mượn sách)
CREATE PROCEDURE SP_SinhVien_MuonSach
    @ma_nd INT,
    @ma_sach INT,
    @ngay_muon DATE,
    @ngay_hen_tra DATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM NguoiDung WHERE ma_nd = @ma_nd AND ma_vt = 3)
    BEGIN
        BEGIN TRANSACTION;
        DECLARE @ma_pm INT;
        
        INSERT INTO PhieuMuon (ma_nd, ngay_muon, ngay_hen_tra, trang_thai)
        VALUES (@ma_nd, @ngay_muon, @ngay_hen_tra, N'Đang mượn');
        
        SET @ma_pm = SCOPE_IDENTITY();
        
        INSERT INTO ChiTietPhieuMuon (ma_pm, ma_sach, ngay_tra_thuc_te, so_lan_gia_han)
        VALUES (@ma_pm, @ma_sach, NULL, 0);
        
        COMMIT;
    END
    ELSE
    BEGIN
        RAISERROR (N'Bạn không phải sinh viên hoặc không có quyền', 16, 1);
    END
END;
GO

-- Proc cho Sinh viên: Trả sách (cập nhật ngày trả, nhưng cần thủ thư xác nhận trạng thái)
CREATE PROCEDURE SP_SinhVien_TraSach
    @ma_pm INT,
    @ma_sach INT,
    @ngay_tra_thuc_te DATE
AS
BEGIN
    -- Kiểm tra xem phiếu mượn có thuộc về sinh viên không
    IF EXISTS (SELECT 1 FROM PhieuMuon pm 
               INNER JOIN NguoiDung nd ON pm.ma_nd = nd.ma_nd 
               WHERE pm.ma_pm = @ma_pm AND nd.ma_vt = 3)
    BEGIN
        UPDATE ChiTietPhieuMuon
        SET ngay_tra_thuc_te = @ngay_tra_thuc_te
        WHERE ma_pm = @ma_pm AND ma_sach = @ma_sach;
        
        -- Kiểm tra nếu tất cả sách trong phiếu đã trả, thì cập nhật trạng thái (nhưng chờ thủ thư xác nhận cuối cùng)
        IF NOT EXISTS (SELECT 1 FROM ChiTietPhieuMuon WHERE ma_pm = @ma_pm AND ngay_tra_thuc_te IS NULL)
        BEGIN
            UPDATE PhieuMuon
            SET trang_thai = N'Đã trả'
            WHERE ma_pm = @ma_pm;
        END
    END
    ELSE
    BEGIN
        RAISERROR (N'Bạn không có quyền trả sách này', 16, 1);
    END
END;
GO

-- Proc cho Thủ thư: Xác nhận mượn (cập nhật trạng thái thành 'Đang mượn' nếu chưa, trigger sẽ giảm số lượng)
CREATE PROCEDURE SP_ThuThu_XacNhanMuon
    @ma_pm INT
AS
BEGIN
    -- Thủ thư có thể xác nhận mượn (không cần kiểm tra CURRENT_USER vì chỉ thủ thư mới gọi được)
    UPDATE PhieuMuon
    SET trang_thai = N'Đang mượn'
    WHERE ma_pm = @ma_pm AND trang_thai <> N'Đang mượn';
END;
GO

-- Proc cho Thủ thư: Xác nhận trả (cập nhật trạng thái thành 'Đã trả', trigger sẽ tăng số lượng)
CREATE PROCEDURE SP_ThuThu_XacNhanTra
    @ma_pm INT
AS
BEGIN
    -- Thủ thư có thể xác nhận trả (không cần kiểm tra CURRENT_USER vì chỉ thủ thư mới gọi được)
    UPDATE PhieuMuon
    SET trang_thai = N'Đã trả'
    WHERE ma_pm = @ma_pm AND trang_thai <> N'Đã trả';
END;
GO

-- Proc cho Thủ thư: Gia hạn (cập nhật so_lan_gia_han và ngay_hen_tra)
CREATE PROCEDURE SP_ThuThu_GiaHan
    @ma_pm INT,
    @ma_sach INT,
    @ngay_hen_tra_moi DATE
AS
BEGIN
    -- Thủ thư có thể gia hạn (không cần kiểm tra CURRENT_USER vì chỉ thủ thư mới gọi được)
    UPDATE ChiTietPhieuMuon
    SET so_lan_gia_han = so_lan_gia_han + 1
    WHERE ma_pm = @ma_pm AND ma_sach = @ma_sach;
    
    UPDATE PhieuMuon
    SET ngay_hen_tra = @ngay_hen_tra_moi
    WHERE ma_pm = @ma_pm;
END;
GO


-- 5. Gán quyền cho Roles
-- Quyền cho Role_SinhVien: Chỉ execute proc mượn/trả của sinh viên, và select view của mình
GRANT SELECT ON View_PhieuMuon_SinhVien TO Role_SinhVien;
GRANT EXECUTE ON SP_SinhVien_MuonSach TO Role_SinhVien;
GRANT EXECUTE ON SP_SinhVien_TraSach TO Role_SinhVien;

-- Quyền cho Role_ThuThu: Execute proc xác nhận, select view tất cả
GRANT SELECT ON View_PhieuMuon_ThuThu TO Role_ThuThu;
GRANT SELECT ON View_ThongTinSinhVien TO Role_ThuThu;
GRANT EXECUTE ON SP_ThuThu_XacNhanMuon TO Role_ThuThu;
GRANT EXECUTE ON SP_ThuThu_XacNhanTra TO Role_ThuThu;
GRANT EXECUTE ON SP_ThuThu_GiaHan TO Role_ThuThu;
-- Cấp quyền select/update hạn chế trên Sach để xem/cập nhật số lượng (nếu cần, nhưng trigger đã xử lý)
GRANT SELECT, UPDATE (so_luong) ON Sach TO Role_ThuThu;

-- 6. Gán role cho users (dựa trên dữ liệu mẫu, giả định tạo SQL users từ NguoiDung)
-- Tạo users nếu chưa có (dùng password từ bảng, nhưng trong thực tế dùng CREATE LOGIN trước)
-- Ví dụ:
-- CREATE LOGIN sv001 WITH PASSWORD = '123456';
-- CREATE USER sv001 FOR LOGIN sv001;
-- ALTER ROLE Role_SinhVien ADD MEMBER sv001;

-- Tương tự cho các user khác.
GO

PRINT 'Đã cập nhật và sắp xếp lại Roles, Views, Triggers, Procedures và Grants.';

-------------------------------------------------
-- 7. Tạo Login, User và Gán Role cho người dùng
-------------------------------------------------
-- 1. Tạo Database Roles
CREATE ROLE Role_SinhVien;
CREATE ROLE Role_ThuThu;
GO
-- 7. Tạo Login, User và Gán Role cho người dùng
-------------------------------------------------
USE [master];
GO

-- Tạo Login cho một số tài khoản ví dụ
CREATE LOGIN [sv001] WITH PASSWORD = '123';
CREATE LOGIN [sv002] WITH PASSWORD = '123';
CREATE LOGIN [thuthu1] WITH PASSWORD = '123';
CREATE LOGIN [thuthu1] WITH PASSWORD = '123';
GO

USE QuanLyThuVien;
GO

-- Tạo User tương ứng trong database
CREATE USER [sv001] FOR LOGIN [sv001];
CREATE USER [sv002] FOR LOGIN [sv002];
CREATE USER [tt001] FOR LOGIN [tt001];

-- Gán role: sv... -> SinhVien, tt... -> ThuThu
ALTER ROLE Role_SinhVien ADD MEMBER [sv001];
ALTER ROLE Role_SinhVien ADD MEMBER [sv002];

ALTER ROLE Role_ThuThu ADD MEMBER [tt001];
GO


-- file function kiểm tra role của user 
USE QuanLyThuVien;
GO

-- Function kiểm tra role của user hiện tại
CREATE FUNCTION fn_GetUserRole(@username NVARCHAR(50))
RETURNS NVARCHAR(50)
AS
BEGIN
    DECLARE @ma_vt INT;
    SELECT @ma_vt = ma_vt FROM NguoiDung WHERE username = @username;
    RETURN (SELECT ten_vt FROM VaiTro WHERE ma_vt = @ma_vt);
END;
GO

-- Function lấy info sinh viên/thủ thư
CREATE FUNCTION fn_GetUserInfo(@ma_nd INT)
RETURNS TABLE
AS
RETURN
(
    SELECT nd.ma_nd, nd.ho_ten, nd.email, vt.ten_vt,
           CASE WHEN vt.ma_vt = 3 THEN sv.lop ELSE tt.chuc_vu END AS chi_tiet
    FROM NguoiDung nd
    INNER JOIN VaiTro vt ON nd.ma_vt = vt.ma_vt
    LEFT JOIN SinhVien sv ON nd.ma_nd = sv.ma_nd
    LEFT JOIN ThuThu tt ON nd.ma_nd = tt.ma_nd
    WHERE nd.ma_nd = @ma_nd
);
GO

