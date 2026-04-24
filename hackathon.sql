CREATE DATABASE hackathon;
USE hackathon;

CREATE TABLE Creator(
	creator_id VARCHAR(5) PRIMARY KEY NOT NULL,
	creator_name VARCHAR(100) NOT NULL,
	creator_email VARCHAR(100) NOT NULL,
	creator_phone VARCHAR (15) NOT NULL,
	creator_platform VARCHAR(50) NOT NULL
);

CREATE TABLE Studio(
	studio_id VARCHAR (5) PRIMARY KEY NOT NULL,
    studio_name VARCHAR(100) NOT NUll,
    studio_location VARCHAR (100) NOT NULL,
    hourly_price DECIMAL (10,2) NOT NULL,
    studio_status VARCHAR (20) NOT NULL
);


CREATE TABLE LiveSession(
	session_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
	creator_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (creator_id) REFERENCES Creator (creator_id),
    studio_id VARCHAR (5) NOT NULL,
	FOREIGN KEY (studio_id) REFERENCES Studio (studio_id),
    session_date DATE NOT NULL,
    duration_hours INT NOT NULL
);

CREATE TABLE Payment (
	payment_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    session_id INT NOT NULL,
    FOREIGN KEY (session_id) REFERENCES LiveSession(session_id),
    payment_method VARCHAR(50) NOT NULL,
    payment_amount DECIMAL (10,2) NOT NULL,
    payment_date DATE NOT NULL
);


INSERT INTO Creator (creator_id,creator_name,creator_email,creator_phone,creator_platform)
VALUES 
('CR01' ,'Nguyen Van A','a@live.com',0901111111,'Tiktok'),
('CR02' ,'Tran Thi B','b@live.com',0902222222,'Youtube'),
('CR03' ,'Le Minh C','c@live.com',0903333333,'Facebook'),
('CR04' ,'Pham Thi D','d@live.com',0904444444,'Tiktok'),
('CR05' ,'Nguyen Van A','a@live.com',0901111111,'Tiktok');


INSERT INTO Studio (studio_id,studio_name,studio_location,hourly_price,studio_status)
VALUES 
('ST01' ,'Studio A','Ha Noi',20.00,'Available'),
('ST02' ,'Studio B','HCM',25.00,'Available'),
('ST03' ,'Studio C','Danang',30.00,'Booked'),
('ST04' ,'Studio D','Ha Noi',22.00,'Available'),
('ST05' ,'Studio E','Can Tho',18.00,'Maintenance');

INSERT INTO LiveSession (creator_id,studio_id,session_date,duration_hours)
VALUES 
('CR01','ST01','2025-05-01',3),
('CR02','ST02','2025-05-02',4),
('CR03','ST03','2025-05-03',2),
('CR04','ST04','2025-05-04',5),
('CR05','ST05','2025-05-05',1);

INSERT INTO Payment ( session_id,payment_method,payment_amount,payment_date)
VALUES 
(1,'Cash',60.00,'2025-05-01'),
(2,'Credit Card',100.00,'2025-05-02'),
(3,'Bank Transfer',60.00,'2025-05-03'),
(4,'Credit Card',110.00,'2025-05-04'),
(5,'Cash',25.00,'2025-05-05');

-- Cập nhật creator_platform của creator CR03 thành "YouTube"
UPDATE Creator 
SET creator_platform = 'YouTube'
WHERE creator_id = 'CR03';

-- Do studio ST05 hoạt động trở lại, cập nhật studio_status = 'Available' và giảm hourly_price 10%
UPDATE Studio 
SET studio_status = 'Available', hourly_price = hourly_price * 0.9
WHERE studio_id = 'ST05';

-- Xóa các payment có payment_method = 'Cash' và payment_date trước ngày 2025-05-03.
DELETE FROM Payment
WHERE payment_method = 'Cash' AND payment_date < '2025-05-03';

-- Liệt kê studio có studio_status = 'Available' và hourly_price > 20
SELECT * FROM Studio 
WHERE studio_status = 'Available' AND hourly_price > 20;

-- Lấy thông tin creator (creator_name, creator_phone) có nền tảng là TikTok.(5 điểm)
SELECT creator_name AS 'Ten', creator_phone AS 'So_Dien_Thoai'
FROM Creator 
WHERE creator_platform = 'TikTok';

-- Hiển thị danh sách studio gồm studio_id, studio_name, hourly_price sắp xếp theo giá thuê giảm dần.(5 điểm)
SELECT studio_id,studio_name,hourly_price
FROM Studio
ORDER BY hourly_price DESC;

-- Lấy 3 payment đầu tiên có payment_method = 'Credit Card'. (5 điểm)
SELECT * FROM Payment
WHERE payment_method = 'Credit Card' 
LIMIT 3;
  
-- Hiển thị danh sách creator gồm creator_id, creator_name bỏ qua 2 bản ghi đầu và lấy 2 bản ghi tiếp theo.(5 điểm)

SELECT creator_id, creator_name
FROM Creator 
LIMIT 3 OFFSET 1; 

-- Hiển thị danh sách livestream gồm: session_id, creator_name, studio_name, duration_hours, payment_amount. (5 điểm)

