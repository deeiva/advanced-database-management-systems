create database det;
use det;
create table student(Roll_no int primary key not null,
Name varchar(20) not null,Address varchar(30),Total_marks int not null);
create table Admission(Roll_no int,c_id int,sem int,
foreign key (Roll_no) references student(Roll_no),
foreign key (c_id) references course(c_id)) ;
create table course(c_id int primary key not null,course_name varchar(10),
fees int ,st_count int not null);
insert into student values(101,"Aron","veedu 1",85),(102,"abhimanyu","veedu 2",90),
(103,"Abin","veedu 3",70),(104,"Abhishek","veedu 4",80),(105,"Abraham","veedu 5",84);
insert into course values (001,"DBMS",15000,20),(002,"JAVA",20000,50),(003,"NSA",10000,15);
insert into Admission values(105,002,2),(104,001,3),(103,002,2),(102,002,2),(101,003,2);

create trigger coun
AFTER INSERT ON Admission
FOR EACH ROW
update course set st_count = st_count+1 where c_id=new.c_id;

create view hello as 
select s.name,s.Address from student as s join Admission  as a on
s.Roll_no=a.Roll_no where a.Roll_no is NULL;
select * from hello;

 
 select sum(fees) from course  join Admission on
 course.c_id=(select Admission.c_id from Admission
 where Admission.Roll_no=105);
 
 select count(Roll_no) from Admission  group by sem;
 
 



