CREATE DATABASE OnlineLearning;
USE OnlineLearning;

-- Bảng Sinh viên
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Bảng Khóa học
CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    sessions INT CHECK (sessions > 0)
);

-- Bảng Giảng viên
CREATE TABLE Teacher (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Bảng Đăng ký học
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- Bảng Kết quả học tập
CREATE TABLE Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    midterm_score DECIMAL(3,1) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(3,1) CHECK (final_score BETWEEN 0 AND 10),
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- Thêm sinh viên
INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyen Van A', '2002-05-10', 'a@example.com'),
('Tran Thi B', '2001-09-20', 'b@example.com'),
('Le Van C', '2003-01-15', 'c@example.com'),
('Pham Thi D', '2002-12-01', 'd@example.com'),
('Hoang Van E', '2000-07-07', 'e@example.com');

-- Thêm khóa học
INSERT INTO Course (course_name, description, sessions) VALUES
('Database Systems', 'Learn SQL and DB design', 15),
('Web Development', 'HTML, CSS, JS basics', 20),
('Machine Learning', 'Intro to ML algorithms', 25),
('Computer Networks', 'Networking fundamentals', 18),
('Operating Systems', 'OS concepts and design', 22);

-- Thêm giảng viên
INSERT INTO Teacher (full_name, email) VALUES
('Nguyen Van Teacher1', 't1@example.com'),
('Tran Thi Teacher2', 't2@example.com'),
('Le Van Teacher3', 't3@example.com'),
('Pham Thi Teacher4', 't4@example.com'),
('Hoang Van Teacher5', 't5@example.com');

-- Thêm đăng ký học
INSERT INTO Enrollment (student_id, course_id, enrollment_date) VALUES
(1, 1, '2026-01-10'),
(2, 2, '2026-01-12'),
(3, 3, '2026-01-15'),
(4, 4, '2026-01-18'),
(5, 5, '2026-01-20');

-- Thêm kết quả học tập
INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES
(1, 1, 7.5, 8.0),
(2, 2, 6.0, 7.0),
(3, 3, 8.5, 9.0),
(4, 4, 5.5, 6.5),
(5, 5, 9.0, 9.5);

-- Cập nhật email cho một sinh viên
UPDATE Student SET email = 'new_a@example.com' WHERE student_id = 1;

-- Cập nhật mô tả cho một khóa học
UPDATE Course SET description = 'Advanced SQL and DB design' WHERE course_id = 1;

-- Cập nhật điểm cuối kỳ cho một sinh viên
UPDATE Result SET final_score = 8.5 WHERE student_id = 1 AND course_id = 1;

-- Xóa một lượt đăng ký học không hợp lệ
DELETE FROM Enrollment WHERE enrollment_id = 1;

-- Xóa kết quả học tập tương ứng
DELETE FROM Result WHERE student_id = 1 AND course_id = 1;

-- Lấy danh sách tất cả sinh viên
SELECT * FROM Student;

-- Lấy danh sách giảng viên
SELECT * FROM Teacher;

-- Lấy danh sách các khóa học
SELECT * FROM Course;

-- Lấy thông tin các lượt đăng ký khóa học
SELECT * FROM Enrollment;

-- Lấy thông tin các kết quả học tập
SELECT * FROM Result;
