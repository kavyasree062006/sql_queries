---Student DataBase Management
---Create, Insert, Select and Update Operations

CREATE DATABASE College;
use college;
CREATE TABLE SD(
student_id INT,
name VARCHAR(50),
age INT,
marks DECIMAL(5,2)
);

INSERT INTO SD(student_id,name,age,marks)
VALUE
(101,'jessi',19,86),
(102,'shiny',20,98),
(103,'ayisha',21,99);
 SELECT * FROM SD;

select name,marks from SD;
UPDATE SD
SET marks=70
WHERE student_id=101;
SELECT * FROM SD;

set sql_safe_updates=0;
delete from SD
where student_id=103;
set sql_safe_updates=1;
select * from SD;

ALTER TABLE SD
ADD email VARCHAR(100);
select * from SD;
desc SD;

ALTER TABLE SD
MODIFY name VARCHAR(50);
desc SD;

ALTER TABLE SD
RENAME COLUMN NAME TO student_name;
desc SD;

ALTER TABLE SD
DROP COLUMN email;
desc SD;




---Employee DataBase Management
---Create, Insert and Update Operations


CREATE DATABASE companyDB;
USE companyDB;

CREATE TABLE EmployeeDB(
employee_id INT,
name VARCHAR(50),
age INT,
salary DECIMAL(10,2),
department VARCHAR(50)
);

INSERT INTO EmployeeDB(employee_id,name,age,salary,department)
values
(101,'priya',20,24000,'sales'),
(102,'shiny',20,47000,'tech'),
(103,'sree',20,48000,'finance'),
(104,'ayisha',20,50000,'it'),
(105,'snehs',29,32000,'marketing');
SELECT * FROM EmployeeDB;

set sql_safe_updates=0;
update EmployeeDB
SET salary=45000
where employee_id=103;
SELECT * FROM EmployeeDB;

ALTER TABLE EmployeeDB
ADD email VARCHAR(100);
SELECT * FROM EmployeeDB;

DELETE FROM EmployeeDB
WHERE employee_id=105;
SELECT * FROM EmployeeDB;




---Person and Passport Management
---One-to-One Relationship using Primary key and Foreign key

CREATE DATABASE person_passport;
USE person_passport;

CREATE TABLE person(
person_id INT PRIMARY KEY,
name VARCHAR(50)
);

CREATE TABLE passport(
passport_id INT PRIMARY KEY,
passport_name VARCHAR(20),
person_id INT UNIQUE,
FOREIGN KEY(person_id)
REFERENCES person(person_id)
);

INSERT INTO person
VALUES
(1,'rahul'),
(2,'priya');

INSERT INTO passport
VALUES
(101,'IND12345',1),
(102,'IND762006',2);

SELECT * FROM passport;



---Employee and Department Management
---One-to-Many Relationship with Foreign key and join


CREATE DATABASE Employee_department;
USE Employee_department;

CREATE TABLE Department(
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50)
);

CREATE TABLE Employee(
emp_id INT PRIMARY KEY,
emp_name VARCHAR(50),
salary DECIMAL(10,2),
dept_id INT,
FOREIGN KEY (dept_id)
REFERENCES Department(dept_id)
);

INSERT INTO department
VALUES
(10,'IT'),
(20,'HR'),
(30,'Finance');


INSERT INTO Employee
VALUES
(101,'Rahul',40000,10),
(102,'Priya',45000,10),
(103,'Kiran',35000,20),
(104,'Sneha',50000,30);

SELECT 
e.emp_name,
d.dept_name
FROM Employee e
JOIN Department d
ON e.dept_id=d.dept_id;








