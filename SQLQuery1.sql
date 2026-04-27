-- =============================
-- 0. DATABASE
-- =============================
CREATE DATABASE PTIT_QLSV;
GO
USE PTIT_QLSV;
GO
DROP TABLE IF EXISTS KetQuaHocTap;
DROP TABLE IF EXISTS HocPhi;
DROP TABLE IF EXISTS DangKy;
DROP TABLE IF EXISTS ThoiKhoaBieu;
DROP TABLE IF EXISTS LopHocPhan;
DROP TABLE IF EXISTS PhongHoc;
DROP TABLE IF EXISTS GiangVien;
DROP TABLE IF EXISTS HocKy;
DROP TABLE IF EXISTS MonHoc;
DROP TABLE IF EXISTS SinhVien;
DROP TABLE IF EXISTS LopHanhChinh;
DROP TABLE IF EXISTS HeDaoTao;
DROP TABLE IF EXISTS KhoaTuyen;
DROP TABLE IF EXISTS Nganh;
DROP TABLE IF EXISTS Khoa;
DROP TABLE IF EXISTS CoSo;
-- =============================
-- 1. COSO
-- =============================

CREATE TABLE CoSo (
    MaCoSo VARCHAR(10) PRIMARY KEY,
    TenCoSo NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(200),
    KhuVuc NVARCHAR(50) CHECK (KhuVuc IN (N'Bắc', N'Trung', N'Nam'))
);

-- =============================
-- 2. KHOA
-- =============================

CREATE TABLE Khoa (
    MaKhoa VARCHAR(10) PRIMARY KEY,
    TenKhoa NVARCHAR(150) NOT NULL,
    MaCoSo VARCHAR(10) NOT NULL,
    CONSTRAINT FK_Khoa_CoSo FOREIGN KEY (MaCoSo) REFERENCES CoSo(MaCoSo)
);

-- =============================
-- 3. NGANH
-- =============================

CREATE TABLE Nganh (
    MaNganh VARCHAR(10) PRIMARY KEY,
    TenNganh NVARCHAR(150) NOT NULL,
    MaKhoa VARCHAR(10) NOT NULL,    
    CONSTRAINT FK_Nganh_Khoa FOREIGN KEY (MaKhoa) REFERENCES Khoa(MaKhoa)
);

-- =============================
-- 4. KHOA TUYEN
-- =============================

CREATE TABLE KhoaTuyen (
    MaKhoaHoc VARCHAR(10) PRIMARY KEY,
    NamVaoHoc INT NOT NULL UNIQUE
);

-- =============================
-- 5. HE DAO TAO
-- =============================

CREATE TABLE HeDaoTao (
    MaHe VARCHAR(10) PRIMARY KEY,
    TenHe NVARCHAR(100) NOT NULL
);

-- =============================
-- 6. LOP HANH CHINH
-- =============================

CREATE TABLE LopHanhChinh (
    MaLop VARCHAR(20) PRIMARY KEY,
    TenLop NVARCHAR(100) NOT NULL,
    MaNganh VARCHAR(10) NOT NULL,
    MaKhoaHoc VARCHAR(10) NOT NULL,
    MaHe VARCHAR(10) NOT NULL,
    CONSTRAINT FK_Lop_Nganh FOREIGN KEY (MaNganh) REFERENCES Nganh(MaNganh),
    CONSTRAINT FK_Lop_KhoaTuyen FOREIGN KEY (MaKhoaHoc) REFERENCES KhoaTuyen(MaKhoaHoc),
    CONSTRAINT FK_Lop_He FOREIGN KEY (MaHe) REFERENCES HeDaoTao(MaHe)
);

-- =============================
-- 7. SINH VIEN
-- =============================

CREATE TABLE SinhVien (
    MaSV VARCHAR(20) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE NOT NULL,
    GioiTinh NVARCHAR(10) CHECK (GioiTinh IN (N'Nam', N'Nữ')),
    Email VARCHAR(120) UNIQUE CHECK (Email LIKE '%@stu.ptit.edu.vn'),
    DienThoai VARCHAR(20),
    DiaChi NVARCHAR(200),
    MaLop VARCHAR(20) NOT NULL,
    
    CONSTRAINT FK_SV_Lop FOREIGN KEY (MaLop) REFERENCES LopHanhChinh(MaLop)
);

-- =============================
-- 8. MON HOC
-- =============================

CREATE TABLE MonHoc (
    MaMon VARCHAR(10) PRIMARY KEY,
    TenMon NVARCHAR(120) NOT NULL,
    SoTinChi INT CHECK (SoTinChi BETWEEN 1 AND 6)
);

-- =============================
-- 9. HOC KY
-- =============================

CREATE TABLE HocKy (
    MaHocKy VARCHAR(20) PRIMARY KEY,
    NamHoc VARCHAR(9) NOT NULL,
    KySo INT CHECK (KySo IN (1,2,3)),
    CONSTRAINT UQ_HK UNIQUE (NamHoc, KySo)
);

-- =============================
-- 10. GIANG VIEN
-- =============================

CREATE TABLE GiangVien (
    MaGV VARCHAR(20) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    Email VARCHAR(120) UNIQUE,
    DienThoai VARCHAR(20),
    MaNganh VARCHAR(10) NOT NULL,
    
    CONSTRAINT FK_GV_Nganh FOREIGN KEY (MaNganh) REFERENCES Nganh(MaNganh)
);

-- =============================
-- 11. PHONG HOC
-- =============================

CREATE TABLE PhongHoc (
    MaPhong VARCHAR(20) PRIMARY KEY,
    TenPhong NVARCHAR(50),
    SucChua INT CHECK (SucChua > 0),
    MaCoSo VARCHAR(10) NOT NULL,
    CONSTRAINT FK_Phong_CoSo FOREIGN KEY (MaCoSo) REFERENCES CoSo(MaCoSo)
);

-- =============================
-- 12. LOP HOC PHAN
-- =============================

CREATE TABLE LopHocPhan (
    MaLHP VARCHAR(20) PRIMARY KEY,
    MaMon VARCHAR(10) NOT NULL,
    MaGV VARCHAR(20) NOT NULL,
    MaHocKy VARCHAR(20) NOT NULL,
    MaPhong VARCHAR(20) NOT NULL,
    SiSoToiDa INT CHECK (SiSoToiDa > 0),
    CONSTRAINT FK_LHP_Mon FOREIGN KEY (MaMon) REFERENCES MonHoc(MaMon),
    CONSTRAINT FK_LHP_GV FOREIGN KEY (MaGV) REFERENCES GiangVien(MaGV),
    CONSTRAINT FK_LHP_HK FOREIGN KEY (MaHocKy) REFERENCES HocKy(MaHocKy),
    CONSTRAINT FK_LHP_Phong FOREIGN KEY (MaPhong) REFERENCES PhongHoc(MaPhong)
);

-- =============================
-- 13. THOI KHOA BIEU
-- =============================

CREATE TABLE ThoiKhoaBieu (
    MaTKB INT IDENTITY PRIMARY KEY,
    MaLHP VARCHAR(20) NOT NULL,
    Thu INT CHECK (Thu BETWEEN 2 AND 8),
    TietBatDau INT CHECK (TietBatDau > 0),
    SoTiet INT CHECK (SoTiet > 0),
    CONSTRAINT FK_TKB_LHP FOREIGN KEY (MaLHP) REFERENCES LopHocPhan(MaLHP)
);

-- =============================
-- 14. DANG KY
-- =============================

CREATE TABLE DangKy (
    MaSV VARCHAR(20) NOT NULL,
    MaLHP VARCHAR(20) NOT NULL,
    DiemQT DECIMAL(4,2) CHECK (DiemQT BETWEEN 0 AND 10),
    DiemThi DECIMAL(4,2) CHECK (DiemThi BETWEEN 0 AND 10),
    
    CONSTRAINT PK_DangKy PRIMARY KEY (MaSV, MaLHP),
    CONSTRAINT FK_DK_SV FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV),
    CONSTRAINT FK_DK_LHP FOREIGN KEY (MaLHP) REFERENCES LopHocPhan(MaLHP)
);

-- =============================
-- 15. HOC PHI
-- =============================

CREATE TABLE HocPhi (
    MaHP INT IDENTITY PRIMARY KEY,
    MaSV VARCHAR(20) NOT NULL,
    MaHocKy VARCHAR(20) NOT NULL,
    SoTien DECIMAL(12,2),
    TrangThai NVARCHAR(50) CHECK (TrangThai IN (N'Chưa đóng', N'Đã đóng')),
    CONSTRAINT FK_HP_SV FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV),
    CONSTRAINT FK_HP_HK FOREIGN KEY (MaHocKy) REFERENCES HocKy(MaHocKy)
);

-- =============================
-- 16. KET QUA HOC TAP
-- =============================

CREATE TABLE KetQuaHocTap (
    MaSV VARCHAR(20) NOT NULL,
    MaHocKy VARCHAR(20) NOT NULL,
   
    CONSTRAINT PK_KQ PRIMARY KEY (MaSV, MaHocKy),
    CONSTRAINT FK_KQ_SV FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV),
    CONSTRAINT FK_KQ_HK FOREIGN KEY (MaHocKy) REFERENCES HocKy(MaHocKy)
);


/*
Truy vấn lấy kết quả học tập của sinh viên
SELECT 
    kq.MaSV,
    kq.MaHocKy,
    AVG(dk.DiemQT*0.4 + dk.DiemThi*0.6) AS GPA,
    CASE 
        WHEN AVG(dk.DiemQT*0.4 + dk.DiemThi*0.6) < 2.5 THEN N'Yếu'
        WHEN AVG(dk.DiemQT*0.4 + dk.DiemThi*0.6) < 3.2 THEN N'Trung bình'
        WHEN AVG(dk.DiemQT*0.4 + dk.DiemThi*0.6) < 3.6 THEN N'Khá'
        ELSE N'Giỏi'
    END AS XepLoai
FROM KetQuaHocTap kq
JOIN DangKy dk ON kq.MaSV = dk.MaSV
JOIN LopHocPhan lhp ON dk.MaLHP = lhp.MaLHP
WHERE lhp.MaHocKy = kq.MaHocKy
GROUP BY kq.MaSV, kq.MaHocKy;
*/


