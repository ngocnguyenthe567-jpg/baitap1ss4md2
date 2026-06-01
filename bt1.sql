USE md2;



DROP TABLE IF EXISTS students;
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    gender VARCHAR(10) NOT NULL,
    email VARCHAR(100) NULL -- Trường này cho phép nhận giá trị NULL (để trống)
);




INSERT INTO students (full_name, birth_date, gender, email) VALUES
('Nguyễn Trung Kiên', '2005-04-12', 'Nam', 'kiennt@gmail.com'),
('Phạm Hải Yến', '2006-09-20', 'Nữ', 'yenph@gmail.com'),
('Trần Đăng Khoa', '2005-11-05', 'Nam', NULL), -- Sinh viên chưa có email sử dụng từ khóa NULL
('Lê Hoàng Yến Nhi', '2004-01-15', 'Nữ', 'nhilhy@gmail.com'),
('Vũ Minh Triết', '2005-07-30', 'Nam', 'trietvm@gmail.com');


-- Yêu cầu 1: Hiển thị toàn bộ danh sách sinh viên cùng tất cả các thông tin
SELECT * FROM students;

-- Yêu cầu 2: Chỉ hiển thị các cột được chỉ định (mã sinh viên, họ tên, email)
SELECT 
    student_id, 
    full_name, 
    email
FROM students;