create database Students_db;
use Students_db;

create table Students (
student_id int primary key,
first_name varchar(50),
last_name varchar(50),
place_of_birth varchar(50),
monthly_salary int,
Major varchar(50)
);

insert into Students (student_id, first_name, last_name, place_of_birth, monthly_salary, Major) values
(1, 'Laziz', 'Hakimov', 'Samarqand', 500, 'Economics'),
(2, 'Barno', 'Rajabova', 'Navoiy', 350, 'IT'),
(3, 'Sherali', 'Bozorov', 'Bukhara', 400, 'Accounting'),
(4, 'Malika', 'Husanova', 'Navoiy', 250, 'Economics'),
(5, 'Akbar', 'Ibraimov', 'Tashkent', 300, 'IT');

select first_name, last_name, place_of_birth
from Students
where Major = 'IT';

select * from Students
where monthly_salary > '250'
and place_of_birth not in ('Tashkent', 'Bukhara');

SET SQL_SAFE_UPDATES = 0;

update  Students
set monthly_salary = '320'
where monthly_salary < '300'
and place_of_birth = 'Navoiy';

SET SQL_SAFE_UPDATES = 1;

select student_id, first_name, monthly_salary, Major
from Students
where monthly_salary < (select avg(monthly_salary)from Students);

create table Student (
student_id int primary key,
student_name varchar(50)
);

insert into Student (student_id, student_name) values
(1, 'Akrom'),
(2, 'Shermat'),
(3, 'Kamol');

create  table professor (
professor_id int primary key,
professor_name varchar(50)
);

insert into professor (professor_id, professor_name) values
(1, 'Zokirov'),
(2, 'Hakimov'),
(3, 'Ochilov');

create table Grade (
id int primary key auto_increment,
student_id int,
professor_id int,
grade int,
subject varchar(50),
foreign key (student_id) references Student (student_id),
foreign key (professor_id) references professor (professor_id)
);


insert into Grade ( student_id, professor_id, grade, subject) values
( 1, 3, 5, 'DBMS'),
( 2, 2, 4, 'Web programming'),
( 3, 1, 3, 'Project managment');
 
 select s.student_id, s.student_name, p.professor_id, p.professor_name, g.grade, g.subject
 from Grade g
 join Student s on g.student_id = s.student_id
 join professor p on g.professor_id = p.professor_id
 order by s.student_id;