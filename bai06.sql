CREATE DATABASE CineMagic;
USE CineMagic;

CREATE TABLE movies(
    mo_id VARCHAR(10) PRIMARY KEY,
    mo_title VARCHAR(150) NOT NULL,
    mo_duration_minutes INT,
    mo_age_restriction INT DEFAULT 0
);

CREATE TABLE rooms(
    ro_id VARCHAR(10) PRIMARY KEY,
    ro_name VARCHAR(50) NOT NULL,
    ro_max_seats INT,
    ro_status VARCHAR(20) DEFAULT 'active' -- active/maintenance
);

CREATE TABLE showtimes(
    sh_id VARCHAR(10) PRIMARY KEY,
    mo_id VARCHAR(10),
    ro_id VARCHAR(10),
    sh_show_time DATETIME NOT NULL,
    sh_ticket_price DECIMAL(10, 2),
    FOREIGN KEY (mo_id) REFERENCES movies(mo_id),
    FOREIGN KEY (ro_id) REFERENCES rooms(ro_id)
);

CREATE TABLE bookings(
    bk_id VARCHAR(10) PRIMARY KEY,
    sh_id VARCHAR(10),
    bk_customer_name VARCHAR(100) NOT NULL,
    bk_phone VARCHAR(20),
    bk_booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sh_id) REFERENCES showtimes(sh_id)
);

-- THÊM DỮ LIỆU BAN ĐẦU (YÊU CẦU ĐỀ HÔM QUA)
-- 4 phim (1 phim 18+), 3 phòng (1 bảo trì), 5 lịch chiếu, 10 vé
INSERT INTO movies VALUES 
('M01', 'Lat Mat 7', 138, 13),
('M02', 'Vay Ham', 109, 16),
('M03', 'Anh Hung', 115, 18), -- Phim se bi xoa sau nay
('M04', 'Kung Fu Panda 4', 94, 0);

INSERT INTO rooms VALUES 
('R01', 'IMAX 01', 200, 'active'),
('R02', 'Gold Class', 50, 'active'),
('R03', 'Standard 03', 150, 'maintenance');

INSERT INTO showtimes VALUES 
('ST01', 'M01', 'R01', '2026-05-01 19:00:00', 150000),
('ST02', 'M03', 'R01', '2026-05-01 21:30:00', 200000),
('ST03', 'M02', 'R02', '2026-05-02 18:00:00', 120000),
('ST04', 'M03', 'R02', '2026-05-02 20:00:00', 250000),
('ST05', 'M04', 'R01', '2026-05-01 10:00:00', 90000);

-- Khach hang dat ve (Bao gom khach 0987654321 se huy ve)
INSERT INTO bookings (bk_id, sh_id, bk_customer_name, bk_phone) VALUES 
('BK01', 'ST01', 'Hong Anh', '0912345678'),
('BK02', 'ST02', 'Khach Huy Ve', '0987654321'),
('BK03', 'ST04', 'Khach Huy Ve', '0987654321'),
('BK04', 'ST05', 'Nguyen Van A', '0901111222'),
('BK05', 'ST01', 'Tran Thi B', '0903333444'),
('BK06', 'ST03', 'Le Van C', '0905555666'),
('BK07', 'ST04', 'Pham Van D', '0907777888'),
('BK08', 'ST05', 'Vu Van E', '0909999000'),
('BK09', 'ST02', 'Dang Van F', '0910000111'),
('BK10', 'ST01', 'Do Van G', '0912222333');

--  XỬ LÝ BIẾN CỐ HỆ THỐNG 

-- Phong 1 hong dieu hoa -> bao tri
UPDATE rooms SET ro_status = 'maintenance' WHERE ro_id = 'R01';

-- Chuyen lich chieu tu Phong 1 sang Phong 2
UPDATE showtimes SET ro_id = 'R02' WHERE ro_id = 'R01';

-- Huy toan bo ve cua khach 0987654321
DELETE FROM bookings WHERE bk_phone = '0987654321';

-- Go bo phim M03 khoi he thong (Xoa bac thang de tranh loi khoa ngoai)
DELETE FROM bookings WHERE sh_id IN (SELECT sh_id FROM showtimes WHERE mo_id = 'M03');
DELETE FROM showtimes WHERE mo_id = 'M03';
DELETE FROM movies WHERE mo_id = 'M03';

SELECT b.bk_customer_name, m.mo_title, r.ro_name, s.sh_show_time
FROM bookings b, showtimes s, movies m, rooms r
WHERE b.sh_id = s.sh_id 
AND s.mo_id = m.mo_id 
AND s.ro_id = r.ro_id;