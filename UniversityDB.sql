CREATE DATABASE UniversityDB;
CREATE SCHEMA university;
-- 1. Tạo bảng Students trước
CREATE TABLE university.Students (
     student_id SERIAL PRIMARY KEY, -- SERIAL tự động tăng
     first_name VARCHAR(50) NOT NULL,
     last_name VARCHAR(50) NOT NULL,
     birth_date DATE,
     email VARCHAR(100) NOT NULL UNIQUE
);

-- 2. Tạo bảng Courses
CREATE TABLE university.Courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT
);

-- 3. Tạo bảng phụ Enrollments (chứa khóa ngoại)
CREATE TABLE university.Enrollments (
        enrollment_id SERIAL PRIMARY KEY,
        student_id INT,
        course_id INT,
        enroll_date DATE,
        CONSTRAINT fk_student FOREIGN KEY (student_id) REFERENCES university.Students(student_id),
        CONSTRAINT fk_course FOREIGN KEY (course_id) REFERENCES university.Courses(course_id)
);
--b. Thêm ràng buộc tuổi lớn hơn 18 cho bảng
ALTER TABLE university.Students
ADD CONSTRAINT chk_student_age
CHECK (EXTRACT(YEAR FROM CURRENT_DATE) - EXTRACT(YEAR FROM birth_date) >= 18);
--c. Xóa 3 bảng theo trình tự logic không bị lỗi
-- Xóa bảng con (bảng phụ thuộc) trước
DROP TABLE university.Enrollments;

-- Xóa các bảng cha (bảng độc lập) sau (thứ tự của 2 bảng này không quan trọng)
DROP TABLE university.Students;
DROP TABLE university.Courses;
