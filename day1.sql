CREATE DATABASE school;
USE school;

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INT CHECK (age > 0),
    email VARCHAR(100)
);

CREATE TABLE teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    subject VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
INSERT INTO teachers (first_name, last_name, subject) VALUES
('Ada', 'Lovelace', 'Math'),
('Alan', 'Turing', 'Computer Science'),
('Marie', 'Curie', 'Science');

INSERT INTO courses (course_name, teacher_id) VALUES
('Algebra', 1),
('Intro to Programming', 2),
('Chemistry', 3);

INSERT INTO students (first_name, last_name, age, email) VALUES
('John', 'Doe', 20, 'john@mail.com'),
('Jane', 'Smith', 22, 'jane@mail.com'),
('Bob', 'Brown', 19, 'bob@mail.com');

INSERT INTO enrollments (student_id, course_id, grade) VALUES
(1, 1, 'A'),
(1, 2, 'B'),
(2, 2, 'A'),
(3, 3, 'C'),
(2, 3, 'B');