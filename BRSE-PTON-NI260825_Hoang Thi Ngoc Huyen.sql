CREATE DATABASE clinic_management;
USE clinic_management;

-- PHẦN 1: Thao tác với dữ liệu các bảng
-- 1. tạo bảng
CREATE TABLE BenhNhan (
	benhnhan_id VARCHAR(10) PRIMARY KEY NOT NULL,
	ho_ten VARCHAR(100) NOT NULL,
	email VARCHAR(100) NOT NULL UNIQUE,
	so_dien_thoai VARCHAR(15),
	dia_chi VARCHAR(200)
);

CREATE TABLE DichVu (
	dichvu_id VARCHAR(10) PRIMARY KEY NOT NULL,
	ten_dich_vu VARCHAR(150) NOT NULL UNIQUE,
	gia_dich_vu DECIMAL(12,2) NOT NULL CHECK(gia_dich_vu > 0),
	trang_thai VARCHAR(50) NOT NULL DEFAULT 'Hoạt động',
	thoi_gian_uoc_tinh INT NOT NULL
);

CREATE TABLE PhieuKham (
	phieukham_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	benhnhan_id VARCHAR(10) NOT NULL,
	dichvu_id VARCHAR(10) NOT NULL,
	ngay_kham DATE NOT NULL,
	ngay_tai_kham DATE,
	tong_tien DECIMAL(12,2) DEFAULT 0,
	FOREIGN KEY (benhnhan_id) REFERENCES BenhNhan(benhnhan_id),
	FOREIGN KEY (dichvu_id) REFERENCES DichVu(dichvu_id)
);

CREATE TABLE HoaDon (
	hoadon_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	phieukham_id INT NOT NULL,
	phuong_thuc_tt VARCHAR(50) NOT NULL,
	ngay_tt DATE NOT NULL,
	so_tien_tt DECIMAL(12,2) NOT NULL CHECK(so_tien_tt > 0),
	FOREIGN KEY (phieukham_id) REFERENCES PhieuKham(phieukham_id)
);

-- 2. Insert dữ liệu
INSERT INTO BenhNhan(benhnhan_id,ho_ten,email,so_dien_thoai,dia_chi)
VALUES
('BN001' , 'Nguyen Anh Tu', 'tu.nguyen@example.com','0912345678 ', 'Hanoi, Vietnam'),
('BN002' , 'Tran Thi Mai', 'mai.tran@example.com','0923456789 ', 'Ho Chi Minh, Vietnam'),
('BN003' , 'Le Minh Hoang', 'hoang.le@example.com','0934567890 ', 'Danang, Vietnam'),
('BN004' , 'Pham Hoang Nam', 'nam.pham@example.com','0945678901  ', 'Hue, Vietnam'),
('BN005' , 'Vu Minh Thu', 'thu.vu@example.com','0956789012 ', 'Hai Phong, Vietnam'),
('BN006' , 'Nguyen Thi Lan', 'lan.nguyen@example.com','0967890123 ', 'Quang Ninh, Vietnam'),
('BN007' , 'Bui Minh Tuan', 'tuan.bui@example.com','0978901234 ', 'Bac Giang, Vietnam'),
('BN008' , 'Pham Quang Hieu', 'hieu.pham@example.com','0989012345 ', 'Quang Nam, Vietnam');

INSERT INTO DichVu(dichvu_id,ten_dich_vu,gia_dich_vu,trang_thai,thoi_gian_uoc_tinh)
VALUES
('DV001','Khám tổng quát',200.0,'Hoạt động',30),
('DV002','Chụp X-Quang',150.0,'Tạm ngưng',15),
('DV003','Xét nghiệm máu',300.0,'Hoạt động',20),
('DV004','Siêu âm 4D',240.0,'Hoạt động',45),
('DV005','Khám chuyên khoa',250.0,'Hoạt động',30),
('DV006','Nội soi dạ dày',500.0,'Hoạt động',60),
('DV007','Khám mắt',150.0,'Hoạt động',20),
('DV008','Khám tai mũi họng',200.0,'Tạm ngưng',25);

INSERT INTO PhieuKham(phieukham_id,benhnhan_id,dichvu_id,ngay_kham,ngay_tai_kham,tong_tien)
VALUES
(1,'BN001','DV001','2026-09-01','2026-09-10',200.0),
(2,'BN002','DV002','2026-09-02','2026-09-11',150.0),
(3,'BN003','DV003','2026-09-03','2026-09-12',300.0),
(4,'BN004','DV004','2026-09-04','2026-09-13',400.0),
(5,'BN005','DV005','2026-09-05','2026-09-14',250.0),
(6,'BN006','DV006','2026-09-06','2026-09-15',500.0),
(7,'BN007','DV007','2026-09-07','2026-09-16',150.0),
(8,'BN008','DV008','2026-09-08','2026-09-17',200.0);

INSERT INTO HoaDon(hoadon_id,phieukham_id,phuong_thuc_tt,ngay_tt,so_tien_tt)
VALUES 
(1,1,'Cash','2026-09-01',200.0),
(2,2,'Credit Card','2026-09-02',150.0),
(3,3,'Bank Transfer','2026-09-03',300.0),
(4,4,'Cash','2026-09-04',400.0),
(5,5,'Credit Card','2026-09-05',250.0),
(6,6,'Bank Transfer','2026-09-06',500.0),
(7,7,'Cash','2026-09-07',150.0),
(8,8,'Credit Card','2026-09-08',200.0);

-- 3. Update trong bảng phiếu khám với điều kiện phiếu khám có trạng thái hoạt động và ngày khám đã qua
SET SQL_SAFE_UPDATES = 0;
UPDATE PhieuKham
JOIN DichVu
ON DichVu.dichvu_id = PhieuKham.dichvu_id
SET tong_tien = gia_dich_vu + 50.0
WHERE trang_thai = 'Hoạt động' AND ngay_kham < CURDATE();

-- 4. Delete các thanh toántrong HoaDon khi phương thức thanh toán là cash và số tiền thanh toán nhỏ hơn 200.0
DELETE FROM HoaDon
WHERE phuong_thuc_tt = 'Cash' AND so_tien_tt < 200.0;
SET SQL_SAFE_UPDATES = 1;

-- PHẦN 2: Truy vấn dữ liệu
-- 1. Lấy thông tin gồm mã bệnh nhân, họ tên, email, sđt, đchi sắp xếp theo họ tên tăng dần
SELECT benhnhan_id, ho_ten, email, so_dien_thoai, dia_chi
FROM BenhNhan
ORDER BY ho_ten ASC;

-- 2. lấy thông tin mã dvu, tên dvu, giá dịch vụ và thời gian ước tính, sắp xếp theo giá dịch vụ giảm dần
SELECT dichvu_id,ten_dich_vu,gia_dich_vu,thoi_gian_uoc_tinh
FROM DichVu
ORDER BY gia_dich_vu DESC;

-- 3. lấy thông tin mã bệnh nhân, họ tên, mã dịch vụ, ngày khám và ngày tái khám
SELECT 	BenhNhan.benhnhan_id,
		BenhNhan.ho_ten,
		PhieuKham.dichvu_id,
		PhieuKham.ngay_kham,
		PhieuKham.ngay_tai_kham
FROM BenhNhan
JOIN PhieuKham
ON BenhNhan.benhnhan_id = PhieuKham.benhnhan_id;

-- 4. lấy danh sách bệnh nhân và tổng tiền đã thanh toán sắp xếp theo số tiền thanh toán giảm dần
SELECT 	BenhNhan.benhnhan_id,
		BenhNhan.ho_ten,
		HoaDon.phuong_thuc_tt,
		HoaDon.so_tien_tt,
		PhieuKham.tong_tien
FROM PhieuKham
JOIN BenhNhan ON PhieuKham.benhnhan_id = BenhNhan.benhnhan_id
JOIN HoaDon ON PhieuKham.phieukham_id = HoaDon.hoadon_id
ORDER BY HoaDon.so_tien_tt DESC;

-- 5. Lấy thông tin bệnh nhân từ vị trí thứ 2 đến 4 trong bảng bệnh nhân được sắp xếp theo tên bệnh nhân
SELECT *
FROM BenhNhan
ORDER BY ho_ten ASC
LIMIT 3 OFFSET 1;

-- 6. Lấy DS bệnh nhân đăng ký ít nhất 2 phiếu khám và tổng tiền thanh toán trên 500.0 gôm mã bnhan, họ tên, số lượng phiếu 
SELECT 	BenhNhan.benhnhan_id, 
		BenhNhan.ho_ten,
		COUNT(PhieuKham.phieukham_id) AS so_luong_phieu_kham
FROM BenhNhan 
JOIN PhieuKham ON BenhNhan.benhnhan_id = PhieuKham.benhnhan_id
JOIN HoaDon ON PhieuKham.phieukham_id = HoaDon.phieukham_id
GROUP BY BenhNhan.benhnhan_id, BenhNhan.ho_ten
HAVING COUNT(PhieuKham.phieukham_id) >= 2
AND SUM(HoaDon.so_tien_tt) > 500;

-- 7. Lấy DS các dịch vụ có tổng số tiền thanh toán dưới 1000.0 và có ít nhất 3 bệnh nhân đăng ký
SELECT 	DichVu.dichvu_id,
		DichVu.ten_dich_vu,
		DichVu.gia_dich_vu,
		SUM(HoaDon.so_tien_tt) AS tong_thanh_toan
FROM DichVu
JOIN PhieuKham ON DichVu.dichvu_id = PhieuKham.dichvu_id
JOIN HoaDon ON PhieuKham.phieukham_id = HoaDon.phieukham_id
GROUP BY DichVu.dichvu_id, DichVu.ten_dich_vu, DichVu.gia_dich_vu
HAVING SUM(HoaDon.so_tien_tt) < 1000
AND COUNT(PhieuKham.benhnhan_id) >= 3;

-- 8. Lấy DS bệnh nhân có tổng số tiền thanh toán lớn hơn 500.0
SELECT 	BenhNhan.benhnhan_id,
		BenhNhan.ho_ten,
		PhieuKham.dichvu_id,
		SUM(HoaDon.so_tien_tt) AS tong_thanh_toan
FROM BenhNhan 
JOIN PhieuKham ON BenhNhan.benhnhan_id = PhieuKham.benhnhan_id
JOIN HoaDon ON PhieuKham.phieukham_id = HoaDon.phieukham_id
GROUP BY BenhNhan.benhnhan_id, BenhNhan.ho_ten, PhieuKham.dichvu_id
HAVING SUM(HoaDon.so_tien_tt) > 500;

-- 9. Lấy DS có họ tên chứa chữ 'Minh' hoặc địa chỉ ở 'hanoi', sắp xếp theo họ tên tăng dần
SELECT benhnhan_id, ho_ten, email, so_dien_thoai
FROM BenhNhan
WHERE ho_ten LIKE '%Minh%' OR dia_chi = 'Hanoi'
ORDER BY ho_ten ASC;

-- 10. Lấy DS tất cả dịch vụ sắp xếp theo giá dịch vụ giảm dần, hiển thị 3 dịch vụ tiếp theo sau 2 dịch vụ đầu
SELECT dichvu_id,ten_dich_vu,gia_dich_vu
FROM DichVu
ORDER BY gia_dich_vu DESC
LIMIT 3
OFFSET 2;

-- PHẦN 3: Tạo View
-- 1. Tạo view lấy thông tin dịch vụ và bệnh nhân đã đăng ký điều kiện ngày khám nhỏ hơmn ngày 2026-09-08
CREATE VIEW v_DichVu_BenhNhan AS
SELECT 	DichVu.dichvu_id,
		DichVu.ten_dich_vu,
		BenhNhan.benhnhan_id,
		BenhNhan.ho_ten
FROM DichVu
JOIN PhieuKham ON DichVu.dichvu_id = PhieuKham.dichvu_id
JOIN BenhNhan ON PhieuKham.benhnhan_id = BenhNhan.benhnhan_id
WHERE PhieuKham.ngay_kham < '2026-09-08';

-- 2. Tạo view với điều kiện giá dịch vụ lớn hơn 200.0
CREATE VIEW v_BenhNhan_PhieuKham AS
SELECT 	BenhNhan.benhnhan_id,
		BenhNhan.ho_ten,
		DichVu.dichvu_id,
		DichVu.gia_dich_vu
FROM BenhNhan 
JOIN PhieuKham ON BenhNhan.benhnhan_id = PhieuKham.benhnhan_id
JOIN DichVu ON PhieuKham.dichvu_id = DichVu.dichvu_id
WHERE DichVu.gia_dich_vu > 200;

-- PHẦN 4: Tạo Trigger
-- 1. Taọ trigger kiểm tra mỗi khi chèn vào bảng phiếu khám
DELIMITER $$
CREATE TRIGGER trigger_check_insert_phieukham
BEFORE INSERT ON PhieuKham
FOR EACH ROW
BEGIN
	IF NEW.ngay_tai_kham < NEW.ngay_kham THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ngày tái khám không thể trước ngày khám bệnh được!';
	END IF;
END $$
DELIMITER ;

-- 2. Tạo trigger tư cập nhật trạng thái tạm ngưng khi đăng ký quá 50 lần trong ngày
DELIMITER $$
CREATE TRIGGER trigger_update_dichvu_status_on_booking
AFTER INSERT ON PhieuKham
FOR EACH ROW
BEGIN
	DECLARE v_count INT;
	SELECT COUNT(*)
    INTO v_count
    FROM PhieuKham
    WHERE dichvu_id = NEW.dichvu_id
    AND ngay_kham = NEW.ngay_kham;
    
	IF v_count > 50 THEN
		UPDATE DichVu
		SET trang_thai = 'Tạm ngưng'
		WHERE dichvu_id = NEW.dichvu_id;
	END IF;
END$$
DELIMITER ;

-- PHẦN 5: Tạo Store Procedure
-- 

