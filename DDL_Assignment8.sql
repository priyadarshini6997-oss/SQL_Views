create database viewDB;
use viewDB;
create table  students(
student_id int primary key,
student_name varchar(50),
course varchar(50)
);

create table courses(
course varchar(50),
fees int
);

insert into students (student_id, student_name, course) values
(1, 'priya', 'java'),
(2, 'jeevi', 'java'),
(3, 'aishu', 'python'),
(4, 'abi', 'dotnet');

insert into courses (course, fees) values
('java', 50000),
('python', 45000),
('dotnet', 40000);

-- Create a SIMPLE View
create view v_student_courses as
select s.student_name, s.course, c.fees
from students s 
join courses c on s.course = c.course;

-- Display View Data
select * from v_student_courses;

-- CREATE OR REPLACE VIEW
create or replace view v_student_courses as
select s.student_id, s.student_name, s.course, c.fees 
from students s
join courses c on s.course=c.course;
select * from v_student_courses;

create view v_student_courses_info as
select s.student_id, s.course, c.fees
from students s 
join courses c on s.course=c.course;
select * from v_student_courses_info;


