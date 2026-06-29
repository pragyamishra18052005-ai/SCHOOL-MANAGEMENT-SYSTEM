use miao;
show tables ;
describe province ;
select * from province ;

drop table city;
drop table  province  ;


--   TABLE 1: DEPARTMENTS
CREATE TABLE departments (
    dept_id     INT PRIMARY KEY AUTO_INCREMENT,
    dept_name   VARCHAR(80) NOT NULL,
    hod_name    VARCHAR(100),
    established YEAR
);

INSERT INTO departments (dept_name, hod_name, established) VALUES
('Computer Science & Engineering', 'Dr. Rajesh Sharma',  2000),
('Electronics & Communication',   'Dr. Sunita Verma',   2001),
('Mechanical Engineering',        'Dr. Anil Gupta',     1998),
('Information Technology',        'Dr. Priya Mehta',    2003),
('Civil Engineering',             'Dr. Harish Yadav',   1997),
('Applied Sciences',              NULL,                  2010);  -- HOD not assigned

--   TABLE 2: STUDENTS
CREATE TABLE students (
    student_id  INT PRIMARY KEY AUTO_INCREMENT,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) UNIQUE,
    phone       VARCHAR(15),
    dept_id     INT,
    semester    INT CHECK (semester BETWEEN 1 AND 8),
    cgpa        DECIMAL(4,2),
    dob         DATE,
    gender      ENUM('Male','Female','Other'),
    city        VARCHAR(50),
    fees_paid   BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO students (full_name, email, phone, dept_id, semester, cgpa, dob, gender, city, fees_paid) VALUES
('Aarav Sharma',     'aarav@college.edu',    '9811001001', 1, 6, 8.75, '2003-04-10', 'Male',   'Delhi',     TRUE),
('Priya Verma',      'priya@college.edu',    '9811001002', 1, 6, 9.10, '2003-07-22', 'Female', 'Gurugram',  TRUE),
('Rohan Gupta',      'rohan@college.edu',    '9811001003', 2, 4, 7.40, '2004-01-15', 'Male',   'Noida',     TRUE),
('Sneha Patel',      'sneha@college.edu',    '9811001004', 4, 6, 8.20, '2003-09-05', 'Female', 'Faridabad', FALSE),
('Vikram Singh',     'vikram@college.edu',   '9811001005', 1, 8, 5.90, '2002-11-30', 'Male',   'Delhi',     TRUE),
('Neha Joshi',       'neha@college.edu',     '9811001006', 3, 2, 7.80, '2005-03-18', 'Female', 'Gurugram',  FALSE),
('Arjun Mehta',      'arjun@college.edu',    '9811001007', 1, 8, 9.50, '2002-06-25', 'Male',   'Delhi',     TRUE),
('Kavya Reddy',      'kavya@college.edu',    '9811001008', 4, 4, 8.60, '2004-08-14', 'Female', 'Hyderabad', TRUE),
('Siddharth Rao',    'siddharth@college.edu','9811001009', 2, 6, 6.30, '2003-12-02', 'Male',   'Bengaluru', TRUE),
('Ananya Kapoor',    'ananya@college.edu',   '9811001010', 1, 4, 7.95, '2004-05-20', 'Female', 'Delhi',     FALSE),
('Manish Tiwari',    NULL,                   '9811001011', 3, 2, 5.50, '2005-02-08', 'Male',   'Jaipur',    FALSE),  -- NULL email
('Ritu Agarwal',     'ritu@college.edu',     '9811001012', 4, 8, 8.90, '2002-10-17', 'Female', 'Noida',     TRUE),
('Karan Bhatia',     'karan@college.edu',    '9811001013', 1, 6, 8.10, '2003-07-04', 'Male',   'Delhi',     TRUE),
('Divya Nair',       'divya@college.edu',    '9811001014', 2, 4, 7.60, '2004-03-29', 'Female', 'Kochi',     TRUE),
('Harsh Mishra',     'harsh@college.edu',    '9811001015', 1, 2, 6.80, '2005-01-11', 'Male',   'Lucknow',   FALSE),
('Pooja Saxena',     'pooja@college.edu',    '9811001016', 4, 6, 9.20, '2003-08-23', 'Female', 'Agra',      TRUE),
('Rahul Chauhan',    'rahul@college.edu',    '9811001017', 1, 4, 7.30, '2004-06-07', 'Male',   'Delhi',     TRUE),
('Ishita Bose',      'ishita@college.edu',   '9811001018', 3, 8, 8.40, '2002-09-16', 'Female', 'Kolkata',   TRUE),
('Aditya Kumar',     'aditya@college.edu',   '9811001019', 1, 8, 9.00, '2002-04-28', 'Male',   'Patna',     TRUE),
('Shruti Dubey',     'shruti@college.edu',   '9811001020', 2, 6, 7.10, '2003-11-03', 'Female', 'Bhopal',    FALSE);

--   TABLE 3: COURSES
CREATE TABLE courses (
    course_id   INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    dept_id     INT,
    credits     INT DEFAULT 3,
    course_type ENUM('Theory','Lab','Project') DEFAULT 'Theory',
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO courses (course_name, dept_id, credits, course_type) VALUES
('Data Structures & Algorithms', 1, 4, 'Theory'),
('Database Management Systems',  1, 4, 'Theory'),
('DBMS Lab',                     1, 2, 'Lab'),
('Operating Systems',            1, 3, 'Theory'),
('Computer Networks',            1, 3, 'Theory'),
('Analog Electronics',           2, 4, 'Theory'),
('Digital Signal Processing',    2, 3, 'Theory'),
('Thermodynamics',               3, 4, 'Theory'),
('Web Development',              4, 3, 'Theory'),
('Machine Learning',             1, 3, 'Theory'),
('Engineering Mathematics',      NULL, 3, 'Theory'),  -- common course, no dept
('Communication Skills',         NULL, 2, 'Theory');  -- common course

--   TABLE 4: ENROLLMENTS
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id    INT NOT NULL,
    course_id     INT NOT NULL,
    enroll_date   DATE,
    marks_theory  INT,   -- out of 100
    marks_lab     INT,   -- out of 50
    grade         VARCHAR(2),
    UNIQUE KEY uq_enroll (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);

INSERT INTO enrollments (student_id, course_id, enroll_date, marks_theory, marks_lab, grade) VALUES
(1,  1, '2025-07-01', 85, 40, 'A'),
(1,  2, '2025-07-01', 90, 45, 'A+'),
(1,  4, '2025-07-01', 78, NULL, 'B+'),
(2,  1, '2025-07-01', 92, 48, 'A+'),
(2,  2, '2025-07-01', 88, 44, 'A'),
(2,  5, '2025-07-01', 95, NULL, 'A+'),
(3,  6, '2025-07-01', 72, 35, 'B'),
(3,  7, '2025-07-01', 68, NULL, 'B'),
(4,  2, '2025-07-01', 80, 38, 'A'),
(4,  8, '2025-07-01', 75, NULL, 'B+'),
(5,  1, '2025-07-01', 55, 22, 'C'),
(5,  4, '2025-07-01', 60, NULL, 'C+'),
(7,  1, '2025-07-01', 98, 49, 'A+'),
(7,  2, '2025-07-01', 95, 47, 'A+'),
(7,  5, '2025-07-01', 92, NULL, 'A+'),
(8,  9, '2025-07-01', 88, 42, 'A'),
(8,  2, '2025-07-01', 84, 40, 'A'),
(12, 2, '2025-07-01', 91, 46, 'A+'),
(12, 9, '2025-07-01', 87, 43, 'A'),
(16, 2, '2025-07-01', 94, 48, 'A+'),
(16, 9, '2025-07-01', 90, 45, 'A+'),
(19, 1, '2025-07-01', 96, 49, 'A+'),
(19, 4, '2025-07-01', 88, NULL, 'A'),
(13, 1, '2025-07-01', 82, 38, 'A'),
(13, 2, '2025-07-01', 79, 36, 'B+');

--   TABLE 5: FEES
CREATE TABLE fees (
    fee_id      INT PRIMARY KEY AUTO_INCREMENT,
    student_id  INT NOT NULL,
    amount      DECIMAL(10,2) NOT NULL,
    paid_date   DATE,
    semester    INT,
    payment_mode ENUM('Online','Cash','DD') DEFAULT 'Online',
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO fees (student_id, amount, paid_date, semester, payment_mode) VALUES
(1,  85000, '2025-07-05', 6, 'Online'),
(2,  85000, '2025-07-03', 6, 'Online'),
(3,  82000, '2025-07-10', 4, 'Cash'),
(5,  85000, '2025-06-28', 8, 'DD'),
(7,  85000, '2025-07-01', 8, 'Online'),
(8,  82000, '2025-07-08', 4, 'Online'),
(9,  85000, '2025-07-12', 6, 'Online'),
(12, 85000, '2025-06-30', 8, 'Online'),
(13, 85000, '2025-07-04', 6, 'Cash'),
(14, 82000, '2025-07-06', 4, 'Online'),
(16, 85000, '2025-07-02', 6, 'DD'),
(17, 82000, '2025-07-09', 4, 'Online'),
(18, 85000, '2025-07-01', 8, 'Online'),
(19, 85000, '2025-06-27', 8, 'Online');

--   VERIFY
SELECT 'departments' AS `table`, COUNT(*) AS `rows` FROM departments
UNION ALL SELECT 'students',    COUNT(*) FROM students
UNION ALL SELECT 'courses',     COUNT(*) FROM courses
UNION ALL SELECT 'enrollments', COUNT(*) FROM enrollments
UNION ALL SELECT 'fees',        COUNT(*) FROM fees;
-- Q1 Add a new column `blood_group VARCHAR(5)` to the students table.
ALTER TABLE students 
ADD COLUMN blood_group VARCHAR(5);

-- Q2 Insert a new department: 'Artificial Intelligence', HOD: 'Dr. Kavya Menon', Established: 2022.
INSERT INTO departments (dept_name, hod_name, established) 
VALUES ('Artificial Intelligence', 'Dr. Kavya Menon', 2022);
-- Q3 Update the fees_paid status to TRUE for all students in semester 8.
SET SQL_SAFE_UPDATES = 0;

UPDATE students 
SET fees_paid = TRUE 
WHERE semester = 8;

SET SQL_SAFE_UPDATES = 1;
-- Q4 Delete all enrollments where marks_theory is less than 40 (fail condition).
SET SQL_SAFE_UPDATES = 0;

DELETE FROM enrollments 
WHERE marks_theory < 40;
SET SQL_SAFE_UPDATES = 1;
-- Q5 Rename the column `blood_group` to `blood_type` using ALTER TABLE.
ALTER TABLE students 
RENAME COLUMN blood_group TO blood_type;
-- Q6 List all students whose fees are NOT paid. Show name, department, and semester.
select d.dept_name , s.full_name,s.semester , s.fees_paid 
from departments d
join students s
on d.dept_id =s.dept_id
where s.fees_paid = false ; 

-- Q7 Find all courses that do not belong to any department (dept_id is NULL).
SELECT course_name, course_type, credits
FROM courses
WHERE dept_id IS NULL;
-- Q8 Show each student's name, department name, and CGPA. Sort by CGPA descending. (JOIN)
select s.full_name , d.dept_name ,  s.cgpa
from students s
left join departments d 
on s.dept_id = d.dept_id 
ORDER BY s.cgpa DESC;
-- Q9 List all students along with the courses they are enrolled in. Show student name, course name, and grade. (3-table JOIN)
SELECT s.full_name, c.course_name, e.grade
FROM students s
LEFT JOIN enrollments e 
ON s.student_id = e.student_id
LEFT JOIN courses c
 ON e.course_id = c.course_id;
 -- Q10 Find departments that have NO students enrolled in them. (LEFT JOIN + IS NULL)
 SELECT d.dept_name
FROM departments d
LEFT JOIN students s ON d.dept_id = s.dept_id
WHERE s.student_id IS NULL;
-- Q11 Show student name, course name, theory marks, and lab marks for all enrollments where lab marks are NULL. (COALESCE: show 0 for NULL 
-- lab marks)
SELECT s.full_name, c.course_name, e.marks_theory,
       COALESCE(e.marks_lab, 0) AS marks_lab
FROM enrollments e
left JOIN students s ON e.student_id = s.student_id
left JOIN courses c ON e.course_id = c.course_id
WHERE e.marks_lab IS NULL;
select * from enrollments;
-- Q12 Count total number of students in each department.
select count(student_id) from students ;

select d.dept_name,count(s.student_id) as total_students 
from departments d
join students s 
on d.dept_id = s.dept_id 
GROUP BY d.dept_id, d.dept_name;
-- Q13 Find the average CGPA per department. Show only departments with average CGPA above 7.5.
select avg(cgpa) from students ;
select d.dept_name , avg(cgpa) as average_cgpa 
from departments d
left join students s
on d.dept_id = s.dept_id 
GROUP BY d.dept_id, d.dept_name ;
-- Q14 Find the total fees collected per semester. Sort by semester.
select sum(amount) from fees ; 
select semester ,sum(amount)as fees_per_semester 
FROM fees
GROUP BY semester
ORDER BY semester;
-- Q15 Count how many students are enrolled in each course. Show course name and count.
select c.course_name,count(s.student_id) as total_students 
from courses c
join students s
on c.dept_id = s.dept_id 
group by c.course_name ;
-- Q16 Find departments where more than 4 students are enrolled.
select d.dept_name,count(s.student_id) as total_student_enrolled
from departments d
join students s
on d.dept_id = s.dept_id 
group by dept_name 
having count(student_id)  > 4;

-- Q17 Find students whose CGPA is above the college-wide average CGPA. (Scalar Subquery)
SELECT full_name, cgpa
FROM students
WHERE cgpa > (SELECT AVG(cgpa) FROM students);
-- Q18 List students who are NOT enrolled in any course. (NOT IN / NOT EXISTS Subquery)
SELECT full_name
FROM students
WHERE student_id NOT IN (
    SELECT DISTINCT student_id FROM enrollments
);
-- Q19 Find the student(s) with the highest marks_theory in each course. (Correlated Subquery)
SELECT s.full_name, c.course_name, e.marks_theory
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.marks_theory = (
    SELECT MAX(e2.marks_theory)
    FROM enrollments e2
    WHERE e2.course_id = e.course_id
);


-- Q20 Using date functions: Show each student's name, date of birth, current age (in years), and birth month name.
SELECT full_name, dob,
       TIMESTAMPDIFF(YEAR, dob, CURDATE()) AS age,
       MONTHNAME(dob) AS birth_month
FROM students;
-- Q21 Rank students by CGPA within each department using DENSE_RANK(). Show name, dept, CGPA, and rank.
SELECT s.full_name, d.dept_name, s.cgpa,
       DENSE_RANK() OVER (PARTITION BY s.dept_id ORDER BY s.cgpa DESC) AS cgpa_rank
FROM students s
JOIN departments d ON s.dept_id = d.dept_id;

-- Q22 Using NTILE(4), divide all students into 4 quartiles based on CGPA. Show which quartile each student belongs to.

-- Q23 Show each fee payment with a running total of fees collected, ordered by paid_date. (SUM OVER with ORDER BY)
SELECT s.full_name, f.amount, f.paid_date,
       SUM(f.amount) OVER (ORDER BY f.paid_date) AS running_total
FROM fees f
JOIN students s
 ON f.student_id = s.student_id;
 
 -- Q24 For each enrollment record, show the previous and next student's theory marks using LAG and LEAD (partitioned by course_id).
SELECT s.full_name, c.course_name, e.marks_theory,
       LAG(e.marks_theory) OVER (PARTITION BY e.course_id ORDER BY e.student_id) AS prev_marks,
       LEAD(e.marks_theory) OVER (PARTITION BY e.course_id ORDER BY e.student_id) AS next_marks
FROM enrollments e
JOIN students s
 ON e.student_id = s.student_id
JOIN courses c 
ON e.course_id = c.course_id;
-- Q25 Create a VIEW named vw_student_dept showing student name, department name, semester, and CGPA. Query it to list only CSE students.
CREATE VIEW vw_student_dept AS
SELECT s.full_name, d.dept_name, s.semester, s.cgpa
FROM students s
JOIN departments d ON s.dept_id = d.dept_id;
-- Query it
SELECT * FROM vw_student_dept
WHERE dept_name = 'Computer Science & Engineering';

-- Q26 Create a VIEW named vw_topper_per_dept showing the highest CGPA student from each department using a subquery inside the view. Query 
-- and display results.
CREATE VIEW vw_topper_per_dept AS
SELECT s.full_name, d.dept_name, s.cgpa
FROM students s
JOIN departments d ON s.dept_id = d.dept_id
WHERE s.cgpa = (
    SELECT MAX(s2.cgpa)
    FROM students s2
    WHERE s2.dept_id = s.dept_id
);
-- Query it
SELECT * FROM vw_topper_per_dept;
-- Q27 Create a VIEW named vw_fee_summary showing student name, total fees paid, and payment mode. Use it to find students who paid via Cash 
-- or DD.
CREATE VIEW vw_fee_summary AS
SELECT s.full_name, SUM(f.amount) AS total_fees, f.payment_mode
FROM fees f
JOIN students s ON f.student_id = s.student_id
GROUP BY f.student_id, s.full_name, f.payment_mode;

-- Query it
SELECT * FROM vw_fee_summary
WHERE payment_mode IN ('Cash', 'DD');
-- Q28 Create a BEFORE INSERT trigger trg_validate_cgpa on students table. If inserted CGPA > 10 or < 0, automatically set it to 0.00.
delimiter //
create trigger trg_validate_cgpa
before insert on students 
for each row 
begin  if new.cgpa > 10 or new.cgpa < 0 then
set new.cgpa = 0.00 ;
end if ;
end//
delimiter // 

-- Q29 Create an AFTER UPDATE trigger trg_fees_log. When fees_paid changes from FALSE to TRUE, insert a record into fee_audit(student_id, 
-- changed_at) table.
CREATE TABLE fee_audit (
    audit_id   INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    changed_at DATETIME
);
delimiter // 
create trigger trg_fees_log 
after update on students 
for each row 
begin  if old.fees_paid = false and new.fees_paid = true then 
insert into fees_audit(student_id , changed_at)
values (new.student_id , now());
end if;
end//
delimiter //


-- Q30 Test trigger from Q28 by inserting a student with CGPA = 12.5. Show the trigger corrects it to 0.00 automatically using SELECT.
INSERT INTO students (full_name, email, phone, dept_id, semester, cgpa, dob, gender, city)
VALUES ('Test Student', 'test@college.edu', '9999999999', 1, 2, 12.5, '2004-01-01', 'Male', 'Delhi');

-- Verify trigger corrected it
SELECT full_name, cgpa FROM students WHERE email = 'test@college.edu';

-- Q31 Start a transaction. Update fees amount to 90000 for all semester 8 students. Use ROLLBACK to undo. Verify original values are restored 
-- with SELECT.
-- Transaction shuru karo
START TRANSACTION;
UPDATE fees 
SET amount = 90000
WHERE student_id IN (
    SELECT student_id FROM students WHERE semester = 8
);

ROLLBACK;

SELECT f.student_id, f.amount 
FROM fees f
JOIN students s ON f.student_id = s.student_id
WHERE s.semester = 8;
-- Q32 Start a transaction. Insert a new student and a corresponding fees record.Use COMMIT to save permanently. Verify with SELECT.
START TRANSACTION;

INSERT INTO students (full_name, email, phone, dept_id, semester, cgpa, dob, gender, city)
VALUES ('Riya Sharma', 'riya@college.edu', '9811001021', 1, 4, 8.20, '2004-03-15', 'Female', 'Delhi');

INSERT INTO fees (student_id, amount, paid_date, semester, payment_mode)
VALUES (LAST_INSERT_ID(), 82000, CURDATE(), 4, 'Online');

COMMIT;
SELECT * FROM students WHERE email = 'riya@college.edu'; 

-- Q33 Start a transaction. Update a student CGPA, set SAVEPOINT sp1, then update semester. ROLLBACK TO sp1 to undo only the semester update, 
-- then COMMIT.
START TRANSACTION;
UPDATE students SET cgpa = 9.50 WHERE student_id = 1;
SAVEPOINT sp1;
UPDATE students SET semester = 8 WHERE student_id = 1;
ROLLBACK TO sp1;
COMMIT;
SELECT student_id, full_name, cgpa, semester 
FROM students WHERE student_id = 1;





select * from departments ;
select * from students;
select * from courses;
select * from enrollments;
select * from fees ;



