create database school;

use school;

CREATE TABLE STUDENT (
    Name VARCHAR(50),
    Student_number INT PRIMARY KEY,
    Class INT,
    Major VARCHAR(10)
);

CREATE TABLE COURSE (
    Course_name VARCHAR(100),
    Course_number VARCHAR(10) PRIMARY KEY,
    Credit_hours INT,
    Department VARCHAR(10)
);

CREATE TABLE SECTION (
    Section_identifier INT PRIMARY KEY,
    Course_number VARCHAR(10),
    Semester VARCHAR(10),
    Year INT,
    Instructor VARCHAR(50),
    FOREIGN KEY (Course_number) REFERENCES COURSE(Course_number)
);

CREATE TABLE GRADE_REPORT (
    Student_number INT,
    Section_identifier INT,
    Grade CHAR(1),
    PRIMARY KEY (Student_number, Section_identifier),
    FOREIGN KEY (Student_number) REFERENCES STUDENT(Student_number),
    FOREIGN KEY (Section_identifier) REFERENCES SECTION(Section_identifier)
);

CREATE TABLE PREREQUISITE (
    Course_number VARCHAR(10),
    Prerequisite_number VARCHAR(10),
    PRIMARY KEY (Course_number, Prerequisite_number),
    FOREIGN KEY (Course_number) REFERENCES COURSE(Course_number),
    FOREIGN KEY (Prerequisite_number) REFERENCES COURSE(Course_number)
);

insert into student(name,student_number,class,major) values 
('smith','17','1','CS'),
('brown','8','2','CS');

insert into course(course_name,course_number,credit_hours,department)  values 
('intro to cs','CS1310','4','CS'),
('Datastuctures','CS3320','4','CS'),
('Discrete maths','MATH2410','3','MATH'), 
('Database','CS3380','3','CS');

insert into section(section_identifier,course_number,semester,year,instructor) values 
('85','MATH2410','fall','07','king'),
('92','CS1310','fall','07','anderson'),
('102','CS3320','spring','08','kruth'),
('112','MATH2410','fall','08','chang'),
('119','CS1310','fall','08','anderson'),
('135','CS3380','fall','08','stone');

insert into grade_report(student_number,section_identifier,grade) values 
('17','112','B'),
('17','119','C'),
('8','85','A'),
('8','92','A'),
('8','102','B'),
('8','135','A');
select * from grade_report;

insert into prerequisite(course_number,prerequisite_number) values 
('CS3380','CS3320'),
('CS3380','MATH2410'),
('CS3380','CS1310');

select s.Course_number,c.Course_name,g.Grade
from grade_report as g join section as s
on g.section_identifier=s.section_identifier
join course as c
on s.course_number=c.course_number
where Student_number in (select Student_number from student where name="smith");

select st.name,g.Grade
from student as st join grade_report as g
on st.student_number=g.student_number
join section as s
on g.section_identifier=s.section_identifier
where course_number in(select course_number from course where course_name="Database")
and s.Semester="fall" and s.year="08"; 

select p.prerequisite_number


