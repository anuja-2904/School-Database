create database school;
use school;
create table teachers(teacher_id smallint primary key, teacher_name varchar(20), department varchar(20));
create table classes(class_id smallint primary key, class_name varchar(10), class_teacher_id smallint, foreign key(class_teacher_id) references teachers(teacher_id));
create table students(student_id smallint primary key, first_name varchar(15), last_name varchar(15), class_id smallint, foreign key(class_id) references classes(class_id), admission_year year);
create table subjects(subject_id smallint primary key, subject_name varchar(15), teacher_id smallint, foreign key(teacher_id) references teachers(teacher_id));
create table marks(mark_id smallint, student_id smallint, foreign key(student_id) references students(student_id), subject_id smallint, foreign key(subject_id) references subjects(subject_id), marks_scored int);

insert into teachers(teacher_id,teacher_name,department) values
(1, 'Amit Sharma', 'Mathematics'),
(2, 'Sonal Gupta', 'Science'),
(3, 'Rajesh Kumar', 'English'),
(4, 'Priya Nair', 'Computer Science'),
(5, 'Vikram Singh', 'History'),
(6, 'Neha Verma', 'Geography'),
(7, 'Arjun Iyer', 'Science'),
(8, 'Meera Rao', 'Mathematics'),
(9, 'Farhan Ali', 'English'),
(10, 'Kavita Desai', 'Computer Science');

INSERT INTO Classes(class_id, class_name, class_teacher_id) VALUES
(101, 'Class 6', 1),
(102, 'Class 7', 3),
(103, 'Class 8', 5),
(104, 'Class 9', 7),
(105, 'Class 10', 10);

INSERT INTO Students(student_id, first_name, last_name, class_id, admission_year) VALUES
(1001, 'Rahul', 'Mehta', 101, 2025),
(1002, 'Ananya', 'Iyer', 101, 2024),
(1003, 'Rohan', 'Patel', 103, 2025),
(1004, 'Sanya', 'Kapoor', 103, 2025),
(1005, 'Aditya', 'Sharma', 102, 2024),
(1006, 'Kavya', 'Nair', 102, 2014),
(1007, 'Arjun', 'Reddy', 104, 2014),
(1008, 'Ishita', 'Agarwal', 104, 2025),
(1009, 'Vivaan', 'Khanna', 105, 2025),
(1010, 'Diya', 'Chaudhary', 105, 2024);

INSERT INTO Subjects(subject_id, subject_name, teacher_id) VALUES
(201, 'Mathematics', 1),
(202, 'Physics', 2),
(203, 'Chemistry', 7),
(204, 'English', 3),
(205, 'Computer Basics', 4),
(206, 'History', 5),
(207, 'Geography', 6),
(208, 'Mathematics', 8),
(209, 'Grammar', 9),
(210, 'C Programming', 10);

INSERT INTO Marks(mark_id, student_id, subject_id, marks_scored) VALUES
(301, 1001, 201, 65),
(302, 1002, 202, 52),
(303, 1003, 203, 90),
(304, 1004, 204, 66),
(305, 1005, 205, 88),
(306, 1006, 206, 44),
(307, 1007, 207, 52),
(308, 1008, 208, 91),
(309, 1009, 209, 49),
(310, 1010, 210, 87);

#1. Display all students (first_name, last_name) with their class_name.
select first_name,last_name,class_name from classes
inner join students
on classes.class_id = students.class_id;

#2. Show each class_name along with the teacher_name of its class_teacher.
select class_name,teacher_name from teachers
inner join classes
on teachers.teacher_id = classes.class_teacher_id;

#3. List all subjects with the teacher_name who teaches each subject.
select subject_name,teacher_name from teachers
inner join subjects
on teachers.teacher_id = subjects.teacher_id;

#4. Display student_name and marks_scored for each subject_name.
select first_name,last_name,subject_name,marks_scored from students
inner join marks
on students.student_id = marks.student_id
left join subjects
on marks.subject_id = subjects.subject_id;

#5. Show all students who scored more than 75 marks_scored in any subject.
select first_name,last_name,subject_name,marks_scored from students
inner join marks
on students.student_id = marks.student_id
inner join subjects
on marks.subject_id = subjects.subject_id
where marks_scored > 75;

#6. List students who do not have any marks recorded (no entry in Marks table).
select students.student_id,first_name,last_name from students 
left join marks 
on students.student_id = marks.student_id
where marks.student_id is null;

#7. Show subjects that have no marks recorded in the Marks table.
select students.subject_id,subject_name from subjects 
left join marks 
on students.subject_id = marks.subject_id
where marks.subject_id is null;

#8. Display student_name, class_name, and subject_name together with marks_scored.
select first_name,last_name,class_name,subject_name,marks_scored from students
inner join marks
on students.student_id = marks.student_id
inner join subjects
on marks.subject_id = subjects.subject_id
inner join classes
on students.class_id = classes.class_id;

#9. Show total number of students in each class_name.
select class_name,count(student_id) from classes
left join students
on classes.class_id = students.class_id
group by class_name;

#10. Display teacher_name along with the count of subjects they teach.
select teacher_name,count(subject_id)
from teachers
left join subjects
on teachers.teacher_id = subjects.teacher_id
group by teacher_name;

#11. Display all students along with every subject, showing marks_scored as NULL if not attempted.


#12. Show the top scoring student (marks_scored) for each subject_name.


#13. Display class_name and average marks_scored of its students.
select students.student_id,class_name,first_name,last_name,avg(marks_scored)
from students
inner join marks
on students.student_id = marks.student_id 
inner join classes
on students.class_id = classes.class_id
group by students.student_id;

#14. List mathematics subjects taught by teachers who are also class teachers (class_teacher_id) 
select teachers.teacher_id,teacher_name,subject_name from teachers
left join subjects
on teachers.teacher_id = subjects.teacher_id
where subject_name = "Mathematics";


#15. Display students who scored less than 40 marks_scored along with subject_name.
select first_name,last_name,subject_name,marks_scored from marks
inner join subjects
on marks.subject_id = subjects.subject_id
left join students
on marks.student_id = students.student_id
where marks.marks_scored < 60;

#16. Show total marks_scored by each student across all subjects.
select students.student_id,first_name,last_name,sum(marks_scored)
from students
inner join marks
on students.student_id = marks.student_id
group by students.student_id;

#17. Display the class_name with the highest overall average marks_scored.
select class_name,avg(marks_scored)
from classes
left join marks
on classes.class_id = marks.class_id
group by class_name;

#18. List teachers who teach subjects but are not class teachers.
select subject_name,teacher_name from teachers
inner join subjects
on teachers.teacher_id = subjects.teacher_id
left join classes
on teachers.teacher_id = classes.class_teacher_id
where classes.class_teacher_id is null;

#19. Show the student who scored the highest marks_scored in the entire school.
select students.student_id,first_name,last_name,max(marks_scored)
from marks
inner join students
on marks.student_id = students.student_id
group by students.student_id
order by max(marks_scored) desc
limit 1;

#20. Display subjects where all students in the school have marks recorded.
select subject_name,first_name,last_name,marks_scored from students
inner join marks
on students.student_id = marks.student_id
inner join subjects
on subjects.subject_id = marks.subject_id;