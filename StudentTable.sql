create database student_management;
use student_management;
create table student(
id int primary key,
name varchar(50),
marks int
);
insert into student values (221, 'Akash', 78);
insert into student values (334, 'Selvin', 87);
insert into student values (445, 'Ciyon', 94);

select * from student;
alter table student add city varchar(50);
update student set city='Chennai' where id=221;
update student set city='Madurai' where id=334;
update student set city='Coimbatore' where id=445;
select city, count(*)
from student
group by city;
select city, avg(marks)
from student
group by city;

create table course(
id int primary key,
course_name varchar(50)
);
insert into course values(221,'Data Analytics');
insert into course values(334, 'CA');
insert into course values(445, 'Cloud computing');

select student.name, course.course_name
from student
join course on student.id=course.id;

