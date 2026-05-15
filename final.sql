CREATE DATABASE student_management;
USE student_management;

-- bang courses
CREATE TABLE courses(
	course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50) NOT NULL,
    course_code VARCHAR(10) NOT NULL UNIQUE,
    department VARCHAR(100) NOT NULL,
    creation_date DATE
);

-- bang students
CREATE TABLE students(
	student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    major VARCHAR(50) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    gpa DECIMAL(4 , 2) DEFAULT 4.0
);

-- bang enrollments
CREATE TABLE enrollments(
	enrollment_id VARCHAR(5) PRIMARY KEY,
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    enroll_time DATETIME,
    credits INT CHECK(credits > 0),
    status VARCHAR(20) CHECK (status IN ('Pending' , 'Completed' , 'Dropped'))
);

-- bang enrollment_details
CREATE TABLE enrollment_details(
	detail_id VARCHAR(5) PRIMARY KEY,
    enrollment_id VARCHAR(5),
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id),
    attendance_check VARCHAR(100) NOT NULL,
    detail_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- bang academic_logs
CREATE TABLE academic_logs(
	log_id INT PRIMARY KEY AUTO_INCREMENT,
    detail_id VARCHAR(5),
    FOREIGN KEY (detail_id) REFERENCES enrollment_details(detail_id),
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    log_time DATETIME NOT NULL,
    note TEXT
);

-- chen du lieu bang courses
INSERT INTO courses(course_id , course_name , course_code , department , creation_date) VALUES 
(1 , 'Lap trinh Java' , 'JAVA01' , 'CNTT' , '2023-12-03'),
(2 , 'Cau truc du lieu' , 'DSA02' , 'Khoa hoc may tinh' , '1996-11-25'),
(3 , 'Co so du lieu' , 'SQL03' , 'CNTT' , '2001-07-08'),
(4 , 'Mang may tinh' , 'NET04' , 'Truyen thong' , '1998-01-19'),
(5 , 'Tri tue nhan tao' , 'AI05' , 'Khoa hoc may tinh' , '2000-09-30');

-- chen du lieu bang students
INSERT INTO students(student_id , full_name , major , phone_number , gpa) VALUES
(1 , 'Nguyễn Văn Hải' , 'Hệ thống TT' , '0931112223' , 3.8),
(2 , 'Trần Thu Hà' , 'Kỹ thuật PM' , '0932223334' , 4.0),
(3 , 'Lê Quốc Tuấn' , 'An toàn TT' , '0933334445' , 3.6),
(4 , 'Phạm Minh Châu' , 'Dữ liệu lớn' , '0934445556' , 3.9),
(5 , 'Hoàng Gia Bảo' , 'Kỹ thuật PM' , '0935556667' , 3.7);

-- chen du lieu bang enrollments
INSERT INTO enrollments(enrollment_id , course_id , student_id , enroll_time , credits , status) VALUES 
('7001' , 1 , 1 , '2024-05-20 08:00' , 3 , 'Pending'),
('7002' , 2 , 2 , '2024-05-20 09:30' , 4 , 'Completed'),
('7003' , 3 , 3 , '2024-05-20 10:15' , 3 , 'Pending'),
('7004' , 4 , 5 , '2024-05-21 07:00' , 3 , 'Completed'),
('7005' , 5 , 4 , '2024-05-21 08:45' , 4 , 'Dropped');

-- chen du lieu bang enrollment_details
INSERT INTO enrollment_details(detail_id , enrollment_id , attendance_check , detail_date) VALUES
('8001' , '7002' , 'Đủ điều kiện thi' , '2024-05-20 10:00'),
('8002' , '7004' , 'Vắng 1 buổi' , '2024-05-21 08:00'),
('8003' , '7001' , 'Đang học' , '2024-05-20 09:00'),
('8004' , '7003' , 'Nghỉ phép' , '2024-05-20 11:00'),
('8005' , '7005' , 'Không đi học' , '2024-05-21 09:00');

-- chen du lieu bang academic_logs
INSERT INTO academic_logs(log_id , detail_id , student_id , log_time , note) VALUES
(1 , '8003' , 1 , '2024-05-20 09:05' , 'Bắt đầu lớp học'),
(2 , '8001' , 2 , '2024-05-20 10:05' , 'Hoàn tất môn học'),
(3 , '8004' , 3 , '2024-05-20 11:10' , 'Đang sắp xếp lịch bù'),
(4 , '8002' , 5 , '2024-05-21 08:10' , 'Chờ phê duyệt điểm'),
(5 , '8005' , 4 , '2024-05-21 09:05' , 'Hủy do vắng quá số buổi');

-- Viết câu lệnh tăng thêm 1 tín chỉ (credits) cho các bản ghi đăng ký học thỏa mãn đồng thời:
-- Có trạng thái “Completed”.
-- Thuộc môn học có năm tạo (creation_date) < 2000.
UPDATE enrollments
SET credits = credits + 1 
WHERE status = 'Completed' AND course_id IN (
	SELECT creation_date FROM courses
    WHERE YEAR(creation_date) < 2000
);
SELECT * FROM enrollments;

-- Viết câu lệnh xóa các bản ghi trong academic_logs thỏa mãn:
-- Có log_time trước ngày 20/05/2024.
DELETE FROM academic_logs 
WHERE log_time < '2024-05-20 00:00';
SELECT * FROM academic_logs;

-- Liệt kê các thông tin sinh viên gồm full_name, major và gpa của những sinh viên có điểm GPA lớn hơn 3.8 hoặc thuộc chuyên ngành “Kỹ thuật PM”.
SELECT full_name , major , gpa 
FROM students
WHERE gpa > 3.8 OR major LIKE 'Kỹ thuật PM';

-- Liệt kê các thông tin môn học gồm course_name và course_code của những môn học có ngày tạo trong khoảng từ 1998-01-01 đến 2001-12-31 và mã học phần bắt đầu bằng “A”.
SELECT course_name , course_code 
FROM courses
WHERE creation_date BETWEEN '1998-01-01' AND '2001-12-31' 
AND course_code LIKE 'A%';

-- Liệt kê các bản ghi đăng ký học gồm enrollment_id, enroll_time và credits, trong đó danh sách được sắp xếp theo số tín chỉ (credits) giảm dần và chỉ hiển thị 2 bản ghi ở trang thứ hai.
SELECT enrollment_id , enroll_time , credits 
FROM enrollments
ORDER BY credits DESC 
LIMIT 2 OFFSET 2;

--  Liệt kê các thông tin xử lý học vụ gồm tên môn học, họ tên sinh viên, chuyên ngành, số tín chỉ và thời gian đăng ký, với dữ liệu được lấy từ các bảng liên quan trong hệ thống.
SELECT c.course_name , s.full_name , s.major , e.credits , e.enroll_time
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id 
JOIN students s ON s.student_id = e.student_id;

-- Liệt kê các thông tin sinh viên gồm họ tên sinh viên và tổng số tín chỉ mà sinh viên đó đã tích lũy (chỉ tính các đăng ký trạng thái Completed), chỉ hiển thị những sinh viên có tổng số tín chỉ lớn hơn 120
SELECT s.full_name , SUM(e.credits) total_credits , e.status
FROM students s
JOIN enrollments e ON e.student_id = s.student_id 
WHERE e.status = 'Completed'
GROUP BY s.full_name 
HAVING total_credits > 120;

-- Liệt kê các thông tin sinh viên gồm student_id, full_name và gpa của những sinh viên có điểm trung bình (GPA) cao nhất.
SELECT student_id , full_name , gpa
FROM students
ORDER BY gpa DESC
LIMIT 1;

-- Tạo một chỉ mục (index) trên bảng enrollments dựa trên hai thông tin là trạng thái học và số tín chỉ nhằm phục vụ việc tối ưu truy vấn.
CREATE INDEX idx_status_credits ON enrollments(status , credits);

-- Tạo một khung nhìn (view) dữ liệu hiển thị họ tên sinh viên, tổng số môn học đã đăng ký và tổng số tín chỉ mà sinh viên đó đã tích lũy, trong đó không tính các môn bị hủy (Dropped)
CREATE VIEW vw_total_course AS
SELECT s.full_name , SUM(c.course_name) total_courses , SUM(e.credits) total_credits 
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c ON c.course_id = e.course_id
WHERE e.status <> 'Dropped'
GROUP BY s.full_name;
SELECT * FROM vw_total_course;

-- Viết một trigger sao cho khi trạng thái của một bản ghi đăng ký trong bảng enrollments được cập nhật sang giá trị Completed thì hệ thống tự động thêm một bản ghi mới vào bảng academic_logs với các thông tin sau:
-- detail_id: chi tiết đánh giá tương ứng của bản ghi vừa cập nhật.
-- student_id: sinh viên phụ trách bản ghi.
-- note: 'Course completed'.
-- log_time: thời gian hiện tại của hệ thống.

DELIMITER //

CREATE TRIGGER trg_after_status_update 
AFTER UPDATE 
ON enrollments
FOR EACH ROW 
BEGIN
	INSERT INTO academic_logs (detail_id , student_id , note , log_time) VALUES
    (detail_id , student_id , note , log_time);
END //
DELIMITER ;

-- Viết một stored procedure nhận vào mã sinh viên và trả về một thông báo kết quả, trong đó:
-- Nếu tổng số tín chỉ Completed của sinh viên > 100 thì trả về 'Excellent progress'.
-- Nếu bằng 100 thì trả về 'Target met'.
-- Nếu nhỏ hơn 100 thì trả về 'Normal progress'.
DELIMITER //
CREATE PROCEDURE check_status (
	IN p_student_id INT,
    OUT message VARCHAR(20)
)

BEGIN
	DECLARE tt_credits INT;
    
    SELECT SUM(credits) INTO tt_credits
    FROM enrollments
    WHERE status = 'Completed';
    
    IF tt_credits > 100 THEN 
		SET message = 'Excellent progress!';
    ELSEIF tt_credits = 100 THEN 
		SET message = 'Target met!';
	ELSE 
		SET message = 'Normal progress!';
	END IF;
END //
DELIMITER ;

CALL check_status(2 , @message);
SELECT (@message);