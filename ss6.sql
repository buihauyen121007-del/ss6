
CREATE DATABASE QuanLyThuVien;
USE QuanLyThuVien;
CREATE TABLE TacGia (
    MaTacGia INT PRIMARY KEY AUTO_INCREMENT,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);
CREATE TABLE DocGia (
    MaDocGia INT PRIMARY KEY AUTO_INCREMENT,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SoDienThoai VARCHAR(15) UNIQUE
);

INSERT INTO TacGia (TenTacGia, QuocTich) VALUES
('Nguyễn Ngọc Tư', 'Việt Nam'),
('George', 'Anh'),
('Fujiko Fujio', 'Nhật Bản'),
('Dan Brown', 'Mỹ');
INSERT INTO DocGia (TenDocGia, DiaChi, SoDienThoai) VALUES
('Nguyễn Nhật Anh' '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');

SELECT
    MaTacGia,
    TenTacGia,
    QuocTich
FROM
    TacGia
WHERE
    QuocTich = 'Việt Nam';
SELECT
    *
FROM
    DocGia
WHERE
    DiaChi LIKE '%Hà Nội%'; 
    SELECT
    TenDocGia,
    SoDienThoai
FROM
    DocGia;
    
    UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;
UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;

CREATE TABLE Sach (
    MaSach INT PRIMARY KEY AUTO_INCREMENT,
    TenSach VARCHAR(200) NOT NULL,
    NamXuatBan INT,
    MaTacGia INT,
    -- Thiết lập Khóa Ngoại
    FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia)
);
INSERT INTO Sach (TenSach, NamXuatBan, MaTacGia) VALUES
('Cánh đồng bất tận', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);

SELECT
    TenSach,
    NamXuatBan
FROM
    Sach
WHERE
    NamXuatBan >= 1990 AND NamXuatBan <= 2000;
    SELECT
    TenSach,
    NamXuatBan
FROM
    Sach
WHERE
    NamXuatBan BETWEEN 1990 AND 2000;
    SELECT
    TenSach
FROM
    Sach
WHERE
    TenSach = 'Harry Potter và Hòn đá Phù thủy' OR TenSach = 'Harry Potter và Phòng chứa Bí mật';
    SELECT
    TenSach,
    NamXuatBan,
    MaTacGia
FROM
    Sach
WHERE
    MaTacGia = 1 AND NamXuatBan > 2000;
    
    SELECT
    TenSach,
    NamXuatBan
FROM
    Sach
WHERE
    NamXuatBan BETWEEN 1990 AND 2000;
    -- Sử dụng toán tử OR theo yêu cầu
SELECT
    TenSach
FROM
    Sach
WHERE
    TenSach = 'Harry Potter và Hòn đá Phù thủy' OR TenSach = 'Harry Potter và Phòng chứa Bí mật';

-- Hoặc sử dụng IN (tương đương)
/*
SELECT
    TenSach
FROM
    Sach
WHERE
    TenSach IN ('Harry Potter và Hòn đá Phù thủy', 'Harry Potter và Phòng chứa Bí mật');
*/
SELECT
    TenSach,
    NamXuatBan,
    MaTacGia
FROM
    Sach
WHERE
    MaTacGia = 1 AND NamXuatBan > 2000;
    
    SELECT
    TenSach,
    NamXuatBan
FROM
    Sach
WHERE
    NamXuatBan BETWEEN 1990 AND 2000;
    SELECT
    TenSach
FROM
    Sach
WHERE
    TenSach = 'Harry Potter và Hòn đá Phù thủy' OR TenSach = 'Harry Potter và Phòng chứa Bí mật';
    SELECT
    TenSach,
    NamXuatBan,
    MaTacGia
FROM
    Sach
WHERE
    MaTacGia = 1 AND NamXuatBan > 2000;
    
    CREATE TABLE PhieuMuon (
    MaPhieuMuon INT PRIMARY KEY AUTO_INCREMENT,
    MaDocGia INT NOT NULL,
    MaSach INT NOT NULL,
    NgayMuon DATE NOT NULL,
    NgayTra DATE NULL, 
    FOREIGN KEY (MaDocGia) REFERENCES DocGia(MaDocGia),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);
INSERT INTO PhieuMuon (MaDocGia, MaSach, NgayMuon, NgayTra) VALUES
(1, 1, '2024-01-10', '2024-01-25'),
(2, 3, '2024-02-15', NULL),
(1, 2, '2024-03-01', '2024-03-15'),
(3, 4, '2024-03-05', NULL),
(5, 5, '2024-04-20', '2024-05-01');
SELECT
    *
FROM
    PhieuMuon
WHERE
    MaDocGia = 1;
    
    SELECT
    *
FROM
    PhieuMuon
WHERE
    MaDocGia = 1 AND NgayTra IS NULL;
    DELETE FROM PhieuMuon
WHERE MaDocGia = 1;

    