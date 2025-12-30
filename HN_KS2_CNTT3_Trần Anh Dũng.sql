DROP DATABASE IF EXISTS MiniPRJ;
CREATE DATABASE MiniPRJ;
USE MiniPRJ;

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telephone_number VARCHAR(15)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    grade_numbers INT
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    grade DECIMAL(4,1),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student (full_name, email, telephone_number) VALUES
('Nguyen Van Anh', 'nguyenvan@gmail.com', '0123456789'),
('Tran Thi Bich', 'tranthib@gmail.com', '0987654321'),
('Le Van Cuong', 'levan@gmail.com', '0911222333'),
('Phan Thi Dinh', 'phanDinh@gmail.com', '0900111222'),
('Tran Bao He', 'baohih@gmail.com', '0933444555');

INSERT INTO Course (course_name, grade_numbers) VALUES
('Lap Trinh C', 3),
('Hoc Python', 2),
('Co so du lieu', 5),
('Mang may tinh', 4),
('Dam bao chat luong phan mem', 6);

INSERT INTO Enrollment VALUES
(1, 1, 7.5),
(2, 3, 8.0),
(3, 2, 6.5),
(4, 4, 7.0),
(5, 5, 8.5);

UPDATE Enrollment
SET grade = 9.0
WHERE student_id = 2 AND course_id = 3;

SELECT full_name, email, telephone_number
FROM Student;

-- DELETE Course WHERE course_id=101 
-- Hệ thống báo lỗi vì có thể điều kiện các phần tử trong TABLE sai không đúng định dạng hoặc điều kiện sai,thiếu dấu