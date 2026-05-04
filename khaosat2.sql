CREATE DATABASE librarymanagerbook;
USE librarymanagerbook;

-- phần 1 tạo csdl và các bảng 
create table Books(
book_id VARCHAR(5) PRIMARY KEY NOT NULL,
title VARCHAR(150) NOT NULL,
author VARCHAR(100) NOT NULL,
category VARCHAR(50) NOT NULL,
price DECIMAL(10,2) NOT NULL CHECK (PRICE >0),
status VARCHAR(20),
published_year INT 
);

create table Members(
member_id VARCHAR(5) PRIMARY KEY NOT NULL,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL,
phone VARCHAR(15) NOT NULL,
membership_type VARCHAR(50) NOT NULL 
);

create table Loans(
loan_id INT PRIMARY KEY NOT NULL,
book_id VARCHAR(5) NOT NULL,
member_id VARCHAR(5) NOT NULL,
loan_date DATE NOT NULL,
return_date DATE 
);

create table Fines(
fine_id INT PRIMARY KEY NOT NULL,
loan_id INT NOT NULL,
fine_amount DECIMAL(10,2) NOT NULL,
fine_reason VARCHAR(255) NOT NULL 
);

-- phần 2 chèn dữ liệu và thao tác 
INSERT INTO Books values 
('B01','Đất rừng phương nam','Đoàn Giỏi','Tiểu thuyết',120000.00,'Available',2020),
('B02','Lập trình Python','Nguyễn Anh','Công nghệ',250000.00,'Borrowed',2022),
('B03','Kỹ thuật lập trình C','Lê Nam', 'Công nghệ',180000.00,'Available', 2021),
('B04','Số đỏ','Vũ Trọng Phụng', 'Tiểu thuyết',85000.00, 'Borrowed', 2019),
('B05', 'Tư duy logic', 'Phạm Minh', 'Kỹ năng', 150000.00, 'Available', 2023);

INSERT INTO Members values 
('M01', 'Trần Văn An', 'an.tv@gmail.com', '0912345678', 'Student'),
('M02', 'Nguyễn Thị Bình', 'binh.nt@gmail.com', '0987654321', 'Teacher'),
('M03', 'Nguyễn Minh Hiếu', 'hieu.nm@gmail.com', '0911223344', 'Student'),
('M04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0922334455', 'Guest'),
('M05', 'Lê Hồng Anh', 'anh.lh@gmail.com', '0933445566', 'Student');

INSERT INTO Loans values
(1, 'B02', 'M01', '2025-11-10', '2025-11-20'),
(2, 'B04', 'M03', '2025-11-12', NULL),
(3, 'B01', 'M02', '2025-11-15', '2025-11-25'),
(4, 'B02', 'M05', '2025-12-01', NULL),
(5, 'B03', 'M01', '2025-12-05', '2025-12-15'),
(6, 'B05', 'M03', '2025-12-10', NULL);

INSERT INTO Fines values
(1, 1, 15000.00, 'Quá hạn 5 ngày'),
(2, 3, 5000.00, 'Làm rách trang sách'),
(3, 5, 20000.00, 'Quá hạn 7 ngày');

-- yêu cầu cập nhật/xóa 
UPDATE Members 
SET membership_type = 'Teacher' 
WHERE member_id = 'M01';

UPDATE Books 
SET price = price *0.5  
WHERE category = 'Công nghệ';

DELETE FROM Fines 
WHERE fine_amount < 10000;

UPDATE Books 
SET status = 'Lost' 
WHERE published_year < 2020;

UPDATE Loans 
SET return_date = CURDATE() 
WHERE member_id = 'M01' AND return_date IS NULL;

-- phần 3 truy vấn dữ liệu 

SELECT * 
FROM Books 
WHERE price BETWEEN 100000 AND 500000;

SELECT full_name, email 
FROM Members 
WHERE full_name LIKE 'Nguyễn %';

SELECT title, author 
FROM Books 
ORDER BY price DESC;

SELECT * 
FROM Books 
ORDER BY published_year DESC 
LIMIT 3;












