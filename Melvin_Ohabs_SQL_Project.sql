create database student_perfomance;

-- Set safe updatefunction
SET SQL_SAFE_UPDATES = 0;
use student_perfomance;

-- create table 1 and columns
create table Students (student_id int, name varchar(50), 
gender varchar(10), class varchar(10), date_of_birth date);

-- insert values into table 1
insert into students values
(1, 'Adebola Yusuf', 'Male', 'SS1', '2008-04-12'), 
(2, 'Fatima Bello', 'Female', 'SS2', '2007-11-30'), 
(3, 'Uche Chukwu', 'Male', 'SS1', '2008-01-15'), 
(4, 'Maryam Sanni', 'Female', 'SS3', '2006-07-22'), 
(5, 'Tunde Salami', 'Male', 'SS2', '2007-03-19'), 
(6, 'Aisha Abdul', 'Female', 'SS1', '2008-06-25'), 
(7, 'Bola Lawal', 'Male', 'SS3', '2006-09-10'), 
(8, 'Kemi Ajayi', 'Female', 'SS2', '2007-05-05'), 
(9, 'Ifeanyi Okoro', 'Male', 'SS1', '2008-08-18'), 
(10, 'Zainab Usman', 'Female', 'SS3', '2006-12-02'), 
(11, 'Kabiru Musa', 'Male', 'SS2', '2007-10-28'), 
(12, 'Adaeze Nwankwo', 'Female', 'SS1', '2008-03-04'), 
(13, 'Hassan Ibrahim', 'Male', 'SS3', '2006-02-11'), 
(14, 'Blessing Sunday', 'Female', 'SS2', '2007-07-09'), 
(15, 'Emeka Obi', 'Male', 'SS1', '2008-11-06');

-- view table 1
select * from students;

-- create Table 2 and columns
create table subjects (subject_id int, subject_name varchar(30), teacher_name varchar(30));

-- insert values into table 2
insert into subjects values 
(1, 'Mathematics', 'Mrs. Johnson'), 
(2, 'English', 'Mr. Ahmed'), 
(3, 'Biology', 'Ms. Grace'), 
(4, 'Chemistry', 'Mr. Okon'), 
(5, 'Physics', 'Mrs. Bello'), 
(6, 'Government', 'Mr. Musa'), 
(7, 'Economics', 'Ms. David'), 
(8, 'Literature', 'Mr. Udo'), 
(9, 'Agricultural Science', 'Mrs. Adeyemi'), 
(10, 'Geography', 'Mr. Bashir'), 
(11, 'Civic Education', 'Ms. Olamide'), 
(12, 'Computer Science', 'Mr. Thompson'), 
(13, 'Commerce', 'Mrs. Yinka'), 
(14, 'CRS/IRS', 'Mr. Ojo'), 
(15, 'Physical Education', 'Coach Daniel');
-- view table 2
select * from subjects;

-- create table 3 and columns
create table scores (score_id int, student_id int, subject_id int, 
test_score int, exam_score int, term varchar(20)); 

-- insert values into table 3
insert into scores values
(1, 1, 1, 15, 60, 'Term 1'), 
(2, 2, 2, 18, 70, 'Term 1'), 
(3, 3, 3, 12, 50, 'Term 1'), 
(4, 4, 4, 16, 65, 'Term 1'), 
(5, 5, 5, 20, 80, 'Term 1'), 
(6, 6, 6, 17, 62, 'Term 1'), 
(7, 7, 7, 19, 75, 'Term 1'), 
(8, 8, 8, 14, 58, 'Term 1'), 
(9, 9, 9, 13, 55, 'Term 1'), 
(10, 10, 10, 20, 77, 'Term 1'), 
(11, 11, 11, 15, 60, 'Term 1'), 
(12, 12, 12, 18, 66, 'Term 1'), 
(13, 13, 13, 17, 73, 'Term 1'), 
(14, 14, 14, 16, 64, 'Term 1'), 
(15, 15, 15, 19, 76, 'Term 1');
-- view table 3
select * from scores;

-- create table 4
create table attendance (attendance_id int, student_id int,
 subject_id int, attendance_date date, status varchar(20));
 
-- insert values to table 4
insert into attendance values
(1, 1, 1, '2025-06-01', 'Present'), 
(2, 2, 2, '2025-06-01', 'Absent'), 
(3, 3, 3, '2025-06-01', 'Present'), 
(4, 4, 4, '2025-06-01', 'Present'), 
(5, 5, 5, '2025-06-01', 'Absent'), 
(6, 6, 6, '2025-06-01', 'Present'), 
(7, 7, 7, '2025-06-01', 'Present'), 
(8, 8, 8, '2025-06-01', 'Present'), 
(9, 9, 9, '2025-06-01', 'Absent'), 
(10, 10, 10, '2025-06-01', 'Present'), 
(11, 11, 11, '2025-06-01', 'Absent'), 
(12, 12, 12, '2025-06-01', 'Present'), 
(13, 13, 13, '2025-06-01', 'Present'), 
(14, 14, 14, '2025-06-01', 'Present'), 
(15, 15, 15, '2025-06-01', 'Absent');
-- view tables all at once
select * from students;
select * from subjects;
select * from scores;
select * from attendance;

-- ➢ Basic Queries (Direct data retrieval for reporting or filtering) 

-- 1. Retrieve all students' names and classes who were born before the year 2007. 
select name, class from students
where date_of_birth < '2007-01-01';

-- 2. Get a list of all female students in SS3. 
select name,gender,class from students
where gender = 'female' and class = 'SS3';

-- 3. Find all subjects taught by male teachers (e.g., Mr. Ahmed, Mr. Okon). 
SELECT subject_name, teacher_name from subjects
WHERE teacher_name LIKE 'Mr.%';

-- 4. Display all students whose names start with the letter "A". 
select name from students
where name like 'A%';

-- 5. Show details of the student with the highest exam score in Term 1. 
select students.name, scores.exam_score, scores.term from students
join scores
on students.student_id = scores.student_id
order by exam_score desc limit 1;

-- ➢ Aggregation & Grouping (Summarizing for patterns or decision-making) 
-- 1. Calculate the average exam score per class. 
select class, avg(exam_score) as Avg_Exam_Score from students st
join scores sc on st.student_id = sc.student_id
group by class order by Avg_exam_Score;

-- 2. Count how many students are present and absent on '2025-06-01', grouped by class. 
select class, status, count(*) as total_count from students s
join attendance att on s.student_id = att.student_id
where attendance_date = '2025-06-01'
group by class, status order by class,status;

 -- 3. Determine the total score (test + exam) and average score per subject.
select subject_name,SUM(test_score + exam_score) AS total_score,
    AVG(test_score + exam_score) AS average_score
from scores s
join subjects sub on s.subject_id = sub.subject_id
group by subject_name order by subject_name, average_score;


-- 4. Find the number of students per gender in each class. 
select gender,class, count(*) as total_students from students
group by gender, class order by class;

-- 5. List subjects with an average test score below 18. 
SELECT s.subject_name, AVG(sc.test_score) AS avg_test_score
FROM subjects s
JOIN scores sc ON s.subject_id = sc.subject_id
GROUP BY s.subject_name
HAVING AVG(sc.test_score) < 18;

-- ➢ Altering Tables (Schema changes reflecting real-life adjustments) 
-- 1.Add a total_score column to the scores table and update it with the sum of test and exam scores.
alter table scores add column total_score int;
update scores set total_score = test_score + exam_score;
select* from scores;

-- 2. Add a column “age” to the students table and populate it using date of birth and today’s date. 
alter table students add column age int;
select* from students;
UPDATE students
SET age = TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE());

-- 3. Create a new column performance_remark in the scores table and fill it with: 
-- • 'Excellent' if total_score ≥ 85 
-- • 'Good' if between 70–84 
-- • 'Average' if between 50–69 
-- • 'Poor' if below 50 
select * from scores;
alter table scores add column performance_remark int;
ALTER TABLE scores MODIFY performance_remark VARCHAR(20);

update scores set performance_remark = case
when total_score >= 85  then 'excellent'
when total_score between 70  and 84 then 'good'
when total_score between 50 and 69 then 'average'
when total_score < 50 then 'Poor'
else null
end;

-- Create a column “attendance_remark” in the attendance table: 
-- • 'On Time' if status = 'Present' 
-- • 'Missed' if status = 'Absent' 
select * from attendance;
alter table attendance add column attendance_remark varchar(20);
UPDATE attendance
SET attendance_remark = CASE
    WHEN status = 'Present' THEN 'On Time'
    WHEN status = 'Absent' THEN 'Missed'
    ELSE NULL
END;

-- this query was used when my table was auto increasing like 1-15,1-15.
-- 1. Create a new table with only distinct rows
-- CREATE TABLE attendance_new AS
-- SELECT DISTINCT *FROM attendance;
-- 2. Drop the old table
-- DROP TABLE attendance;
-- 3. Rename the new table to the original name
-- RENAME TABLE attendance_new TO attendance;


-- ➢ Joins (Relational insights by combining tables) 
-- 1. List all students along with the subjects they are taking and their respective teachers. 
select ss.sub_code,s.student_id,s.name, sub.subject_name, sub.teacher_name from students s
join student_subjects ss
on s.student_id = ss.student_id
join subjects sub
on ss.subject_id = sub.subject_id;

select * from students;
select * from subjects;
select * from scores;
select * from attendance;
select * from student_subjects;


-- 2. Show student names, subjects, and their total score by joining the students, subjects, and scores tables.
select st.name, sub.subject_name, sc.total_score
from students st
join scores sc on st.student_id = sc.student_id
join subjects sub on sc.subject_id = sub.subject_id;

-- another table is created to create a relationship between the student and the subject table for the purpose of JOINS
create table student_subjects (sub_code int, subject_id int, student_id int);
INSERT INTO student_subjects values
(101,1,1),
(102,2,2),
(103,3,3),
(104,4,4),
(105,5,5),
(106,6,6),
(107,7,7),
(108,8,8),
(109,9,9),
(110,10,10),
(111,11,11),
(112,12,12),
(113,13,13),
(114,14,14),
(115,15,15);

select * from student_subjects;

-- 3. Display students who were absent along with the subject and the teacher responsible for that class. 
select s.name, sub.subject_name,sub.teacher_name,ss.sub_code, att.status from students s
join student_subjects ss
on s.student_id = ss.student_id
join subjects sub
on ss.subject_id = sub.subject_id
join attendance att
on sub.subject_id = att.subject_id
where status = 'Absent';

-- 4. Generate a table that shows each student’s name, class, and attendance status on '2025-06-01'. 
select s.name,s.class,a.status, a.attendance_date from students s
join attendance a
on s.student_id = a.student_id
WHERE a.attendance_date = '2025-06-01';

-- 5. Join the scores and attendance tables to check if students with poor scores were also frequently absent. 
select s.name,sc.performance_remark,a.status from students s
join scores sc
on s.student_id = sc.student_id
join attendance a
on sc.student_id = a.student_id
where sc.performance_remark = 'poor';

-- Unions & Subqueries (Advanced insights using set logic and nested logic) 
-- 1. Find students who were present in their class and scored above 70 in total score using a subquery.
select  s.student_id,s.name,sc.total_score, att.status from students s
join scores sc on s.student_id = sc.student_id
join attendance att on sc.student_id = att.student_id
where total_score > 70 and status = 'Present';

-- 2. Use a subquery to list students who never missed a class (i.e., no record of 'Absent' in attendance).
SELECT s.student_id, s.name, s.class
FROM students s
WHERE s.student_id NOT IN (
    SELECT a.student_id
    FROM attendance a
    WHERE a.status = 'Absent');


-- 3. Create a union of all students who either scored below 50 or were absent, and list them as "At Risk Students". 
SELECT s.student_id, s.name, 'At Risk Student' AS risk_status
FROM students s
JOIN scores sc ON s.student_id = sc.student_id
WHERE total_score < 50
UNION
SELECT s.student_id, s.name, 'At Risk Student' AS risk_status
FROM students s
JOIN attendance a ON s.student_id = a.student_id
WHERE a.status = 'Absent';

-- 4. Use a subquery to determine the top scorer in each subject. 
SELECT sc.subject_id, sub.subject_name, sc.student_id, st.name AS student_name,total_score
FROM scores sc
JOIN students st ON sc.student_id = st.student_id
JOIN subjects sub ON sc.subject_id = sub.subject_id
WHERE total_score = (SELECT MAX(total_score)
    FROM scores s
    WHERE s.subject_id = sc.subject_id)
    ORDER BY total_score DESC;

-- 5. Find all subjects that have more than one student who scored below 60 in total.
SELECT sub.subject_id, sub.subject_name
FROM subjects sub
WHERE sub.subject_id IN (
    SELECT subject_id
    FROM scores
    WHERE exam_score < 60
    GROUP BY subject_id
    HAVING COUNT(student_id) > 1
);


