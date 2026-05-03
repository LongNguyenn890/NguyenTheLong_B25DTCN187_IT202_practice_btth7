create database edu_pro;
use edu_pro;

create table Teachers (
	teacher_id varchar(5) primary key,
    full_name varchar(50) not null,
    salary decimal(15,2) not null check(salary > 0)
);

create table Courses (
	course_id varchar(5) primary key,
    course_name varchar(50) not null,
    teacher_id varchar(5),
    foreign key (teacher_id) references Teachers(teacher_id),
    credits int not null check(credits > 0),
    tuition_fee decimal(15,2) check(tuition_fee > 0) not null
);

create table Students (
	student_id varchar(5) primary key,
    full_name varchar(50) not null,
    dob date not null,
    gender varchar(10)
);

create table Enrollments (
	enrollment_id int primary key auto_increment,
    student_id varchar(5) not null,
    course_id varchar(5) not null,
    foreign key (student_id) references Students(student_id),
    foreign key (course_id) references Courses(course_id),
    enroll_date date not null,
    score decimal(4,2)
);

INSERT INTO Teachers VALUES
('T001', 'Nguyen Van A', 15000000),
('T002', 'Tran Thi B', 18000000),
('T003', 'Le Van C', 17000000);

INSERT INTO Courses VALUES
('C001', 'Tieng Anh Giao Tiep', 'T003', 2, 1800000),
('C002', 'Triet hoc', 'T001', 2, 900000);

INSERT INTO Students VALUES
('S001', 'Nguyen Van Hoc Bong', '2002-01-01', 'Male'),
('S002', 'Tran Thi Tre', '2005-05-05', 'Female'),
('S003', 'Le Van Nho', '2006-06-06', 'Male'),
('S004', 'Pham Thi Chua Dang Ky', '2004-07-07', 'Female');

INSERT INTO Enrollments(student_id, course_id, enroll_date, score) VALUES
('S001', 'C001', '2025-02-01', 9.5),
('S002', 'C001', '2025-02-01', 9.5),
('S003', 'C001', '2025-02-01', 8.0),
('S001', 'C002', '2025-02-05', 7.0),
('S002', 'C002', '2025-02-05', 6.5);

SELECT *
FROM Students
WHERE YEAR(NOW()) - YEAR(dob) > (
	SELECT YEAR(NOW()) - YEAR(dob)
    FROM Students
    WHERE student_id = 'S001'
);

SELECT s.full_name, s.student_id, e.score
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON c.course_id = e.course_id
WHERE c.course_name = 'Tieng Anh Giao Tiep'
AND e.score = (
	SELECT MAX(e2.score)
    FROM Enrollments e2
    JOIN Courses c2 ON e2.course_id = c2.course_id
    WHERE c2.course_name = 'Tieng Anh Giao Tiep'
);

SELECT *
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

DELETE FROM Enrollments
WHERE course_id = 'C008';

DELETE FROM Courses
WHERE course_id = 'C008';
