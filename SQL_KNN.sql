CREATE DATABASE QuanLyNongTrai;
GO
USE QuanLyNongTrai;
GO

-----------------------------------------------------------------
CREATE TABLE KhuVuc (
    KhuVucID INT PRIMARY KEY IDENTITY(1,1),
    TenKhuVuc NVARCHAR(100) NOT NULL,
    MoTa NVARCHAR(255)
);

-----------------------------------------------------------------


CREATE TABLE LoaiTrai (
    LoaiTraiID INT PRIMARY KEY IDENTITY(1,1),
    TenLoaiTrai NVARCHAR(50) NOT NULL
);

-----------------------------------------------------------------


CREATE TABLE Trai (
    TraiID INT PRIMARY KEY IDENTITY(1,1),
    TenTrai NVARCHAR(100) NOT NULL,
    KhuVucID INT NOT NULL,
    MoTa NVARCHAR(255),
	LoaiTraiID INT,
    FOREIGN KEY (KhuVucID) REFERENCES KhuVuc(KhuVucID),
	FOREIGN KEY (LoaiTraiID) REFERENCES LoaiTrai(LoaiTraiID)
);

-- them on delete cascade xoa cac bang co du lieu lien quan
ALTER TABLE Trai
DROP CONSTRAINT FK_Trai_LoaiTrai;

--
ALTER TABLE Trai
ADD CONSTRAINT FK_Trai_LoaiTrai
FOREIGN KEY (LoaiTraiID)
REFERENCES LoaiTrai(LoaiTraiID)
ON DELETE CASCADE;

-- H?y b? khóa ngo?i v?i ON DELETE CASCADE
ALTER TABLE Trai
DROP CONSTRAINT FK_Trai_LoaiTrai;

-- Thêm l?i khóa ngo?i v?i hành ??ng khác (Set NULL ho?c Restrict)
ALTER TABLE Trai
ADD CONSTRAINT FK_Trai_LoaiTrai
FOREIGN KEY (LoaiTraiID)
REFERENCES LoaiTrai(LoaiTraiID)
ON DELETE SET NULL;  -- Ho?c ON DELETE RESTRICT




-- cap nhat khoa ngoai cho bang 
ALTER TABLE Trai
ADD CONSTRAINT FK_Trai_LoaiTrai FOREIGN KEY (LoaiTraiID) REFERENCES LoaiTrai(LoaiTraiID);
-----------------------------------------------------------------
CREATE TABLE ThongTinTrai (
    ThongTinID INT PRIMARY KEY IDENTITY(1,1),
    TraiID INT NOT NULL,
    ConVatID INT NOT NULL, 
    VatTuID INT NOT NULL, 
    MoTa NVARCHAR(255),                  
    NgayCapNhat DATE, 
    FOREIGN KEY (TraiID) REFERENCES Trai(TraiID)
);
------ THEM KHOA NGOAI CON VAT 
ALTER TABLE ThongTinTrai
ADD CONSTRAINT FK_ThongTinTrai_ConVat
FOREIGN KEY (ConVatID) REFERENCES ConVat(ConVatID)
ON DELETE CASCADE;

-----------------------------------------------------------------
CREATE TABLE GiongLoai (
    GiongLoaiID INT PRIMARY KEY IDENTITY(1,1),
    TenGiong NVARCHAR(100) NOT NULL,
    Loai NVARCHAR(50),
    MoTa NVARCHAR(255)
);
-----------------------------------------------------------------
CREATE TABLE ConVat (
    ConVatID INT PRIMARY KEY IDENTITY(1,1),
    TenConVat NVARCHAR(100),
    NgaySinh DATE,
	
    GioiTinh NVARCHAR(10),
    GiongLoaiID INT NOT NULL,
    TraiID INT ,
    MoTa NVARCHAR(255),
    FOREIGN KEY (GiongLoaiID) REFERENCES GiongLoai(GiongLoaiID),
    FOREIGN KEY (TraiID) REFERENCES Trai(TraiID)
);
ALTER TABLE ConVat
DROP CONSTRAINT FK_ConVat_Trai;

ALTER TABLE ConVat
ADD CONSTRAINT FK_ConVat_Trai
FOREIGN KEY (TraiID) REFERENCES Trai(TraiID)
ON DELETE CASCADE;



ALTER TABLE ConVat
ADD TraiID INT;

ALTER TABLE ConVat
ADD CONSTRAINT FK_ConVat_Trai
FOREIGN KEY (TraiID) REFERENCES Trai(TraiID)
ON DELETE SET NULL;
ALTER TABLE ConVat
ADD CONSTRAINT FK_ConVat_TraiID
FOREIGN KEY (TraiID) REFERENCES Trai(TraiID);
-----------------------------------------------------------------
---- CHI TIET CON VAT TRONG TRAI 
CREATE TABLE ChiTietConVat (
    ChiTietConVatID INT PRIMARY KEY IDENTITY(1,1),
    ConVatID INT NOT NULL,
    TraiID INT NOT NULL,
    NgayNhap DATE,
    NgayXuat DATE NULL,
    FOREIGN KEY (ConVatID) REFERENCES ConVat(ConVatID) ON DELETE CASCADE,
    FOREIGN KEY (TraiID) REFERENCES Trai(TraiID) ON DELETE CASCADE
);

-----------------------------------------------------------------

CREATE TABLE ChiTietTrai (
    MaTraiCT INT PRIMARY KEY IDENTITY(1,1),
    SoLuong INT NOT NULL CHECK (SoLuong > 0),
    ConVatID INT NOT NULL,
    FOREIGN KEY (ConVatID) REFERENCES ConVat(ConVatID)
);
-----------------------------------------------------------------

CREATE TABLE SucKhoe (
    SucKhoeID INT PRIMARY KEY IDENTITY(1,1),
    ConVatID INT NOT NULL,
    NgayKiemTra DATE NOT NULL,
    TinhTrang NVARCHAR(255),
    GhiChu NVARCHAR(255),
    FOREIGN KEY (ConVatID) REFERENCES ConVat(ConVatID)
);
-----------------------------------------------------------------

CREATE TABLE PhanQuyen (
    MaPQ INT PRIMARY KEY IDENTITY(1,1),
    TenQuyen NVARCHAR(50) NOT NULL,
    MucLuong DECIMAL(18, 0) NOT NULL
);
-----------------------------------------------------------------

CREATE TABLE NhanVien (
    NhanVienID INT PRIMARY KEY IDENTITY(1,1),
    TenNhanVien NVARCHAR(100) NOT NULL,
	HinhAnh varchar(max) null,
    NgaySinh DATE,
    GioiTinh NVARCHAR(10),
    SDT NVARCHAR(15),
	CCCD CHAR(12),
    DiaChi NVARCHAR(255),
    TaiKhoan NVARCHAR(50) NOT NULL UNIQUE,
    MatKhau NVARCHAR(255) NOT NULL,
    KhuVucID INT,
	TongCong INT DEFAULT 0 CHECK (TongCong >= 0),
    TongLuong DECIMAL(18, 0) NOT NULL,
    MaPQ INT,
    FOREIGN KEY (MaPQ) REFERENCES PhanQuyen(MaPQ),
    FOREIGN KEY (KhuVucID) REFERENCES KhuVuc(KhuVucID)
);

---- cap nhat lai
ALTER TABLE NhanVien
ALTER COLUMN TongLuong DECIMAL(18, 0) NULL;

-----------------------------------------------------------------

CREATE TABLE ChamCong (
    MaChamCong INT PRIMARY KEY IDENTITY(1,1),
    NgayCong DATE NOT NULL,
	TrangThai NVARCHAR(50) NOT NULL,
    NhanVienID INT NOT NULL,
    FOREIGN KEY (NhanVienID) REFERENCES NhanVien(NhanVienID)
);
---------------------------------------------------------------------
CREATE TABLE CaLam (
    MaCa INT PRIMARY KEY IDENTITY(1,1),
    TenCa NVARCHAR(255) NOT NULL,
    GioBatDau TIME NOT NULL,
    GioKetThuc TIME NOT NULL
);
-------------------------------------------------------------
CREATE TABLE PhanCongCaLam (
    PhanCongID INT PRIMARY KEY IDENTITY(1,1),
    NhanVienID INT NOT NULL,
    MoTaCongViec NVARCHAR(255),
    MaCa INT NOT NULL,
    NgayLam DATE NOT NULL,
    FOREIGN KEY (NhanVienID) REFERENCES NhanVien(NhanVienID) ON DELETE CASCADE,
    FOREIGN KEY (MaCa) REFERENCES CaLam(MaCa) ON DELETE CASCADE
);
-----------------------------------------------------------------
CREATE TABLE VatTu (
    VatTuID INT PRIMARY KEY IDENTITY(1,1),
    TenVatTu NVARCHAR(100) NOT NULL,
    LoaiVatTu NVARCHAR(50),
    DonViTinh NVARCHAR(20),
	DonGia DECIMAL(18, 0) NOT NULL,
	 NgayThem DATETIME DEFAULT GETDATE(),
    MoTa NVARCHAR(255)
);


select sum(DonGia) from VatTu

-----------------------------------------------------------------
--- QUAN LY VAT TU TRONG TRAI 

CREATE TABLE QuanLyVatTu (
    QuanLyVatTuID INT PRIMARY KEY IDENTITY(1,1),
    TraiID INT NOT NULL,
    VatTuID INT NOT NULL,
    SoLuongTon INT NOT NULL,
    NgayCapNhat DATE,
    FOREIGN KEY (TraiID) REFERENCES Trai(TraiID),
    FOREIGN KEY (VatTuID) REFERENCES VatTu(VatTuID)
);


ALTER TABLE QuanLyVatTu
ADD CONSTRAINT FK_QuanLyVatTu_VatTu
FOREIGN KEY (VatTuID) REFERENCES VatTu(VatTuID)
ON DELETE CASCADE;
-----------------------------------------------------------------
CREATE TABLE LichSuDiChuyen (
    DiChuyenID INT PRIMARY KEY IDENTITY(1,1),
    ConVatID INT NOT NULL,
    TraiCu INT NOT NULL,
    TraiMoi INT NOT NULL,
    NgayDiChuyen DATE,
    LyDo NVARCHAR(255),
    FOREIGN KEY (ConVatID) REFERENCES ConVat(ConVatID),
    FOREIGN KEY (TraiCu) REFERENCES Trai(TraiID),
    FOREIGN KEY (TraiMoi) REFERENCES Trai(TraiID)
);



ALTER TABLE LichSuDiChuyen
ADD CONSTRAINT FK_LichSuDiChuyen_Trai
FOREIGN KEY (TraiCu) REFERENCES Trai(TraiID)
ON DELETE CASCADE;




-----------------------------------------------------------------

CREATE TABLE LichSuTiemPhong (
    TiemPhongID INT PRIMARY KEY IDENTITY(1,1),
    ConVatID INT NOT NULL,
    NgayTiem DATE,
    LoaiVacXin NVARCHAR(100),
    GhiChu NVARCHAR(255),
    FOREIGN KEY (ConVatID) REFERENCES ConVat(ConVatID)
);


ALTER TABLE LichSuTiemPhong
ADD CONSTRAINT FK_LichSuTiemPhong_ConVat
FOREIGN KEY (ConVatID) REFERENCES ConVat(ConVatID)
ON DELETE CASCADE;
-----------------------------------------------------------------
CREATE TABLE LichSuDieuTri (
    DieuTriID INT PRIMARY KEY IDENTITY(1,1),
    ConVatID INT NOT NULL,
    NgayDieuTri DATE,
    ChanDoan NVARCHAR(255),
    ThuocDieuTri NVARCHAR(100),
    KetQua NVARCHAR(255),
    FOREIGN KEY (ConVatID) REFERENCES ConVat(ConVatID)
);


ALTER TABLE LichSuDieuTri
ADD CONSTRAINT FK_LichSuDieuTri_ConVat
FOREIGN KEY (ConVatID) REFERENCES ConVat(ConVatID)
ON DELETE CASCADE;

-----------------------------------------------------------------
