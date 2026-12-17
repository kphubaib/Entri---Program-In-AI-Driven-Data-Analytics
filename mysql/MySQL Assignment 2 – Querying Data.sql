CREATE DATABASE Employee_Database;
USE employee_database;

CREATE TABLE departments (department_id INT NOT NULL UNIQUE,
department_name VARCHAR(100));

CREATE TABLE Location (location_id INT NOT NULL UNIQUE,
location VARCHAR(30));

CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    gender ENUM('M', 'F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10, 2));

-- 2. Adding email column
ALTER TABLE employees ADD COLUMN EMAIL VARCHAR(100);

-- Widen designation data type (from VARCHAR(100) to VARCHAR(200))
ALTER TABLE employees
MODIFY COLUMN designation VARCHAR(200);

--  Drop the age column
ALTER TABLE employees DROP COLUMN age;

-- Rename hire_date to date_of_joining
ALTER TABLE employees RENAME COLUMN hire_date TO date_of_joining;

-- 3. Table Renaming
RENAME TABLE DEPARTMENTS TO Department_Info;
RENAME TABLE Location TO Locantions;

-- 4. Table Truncation
TRUNCATE TABLE employees;

-- Database & Table Dropping
DROP DATABASE employee_database;
DROP TABLE employee;

CREATE DATABASE employee_database;
USE employee_database;

CREATE TABLE departments
(department_id INT PRIMARY KEY,
department_name VARCHAR(100) NOT NULL UNIQUE);

CREATE TABLE location
(location_id INT PRIMARY KEY AUTO_INCREMENT,
location VARCHAR(30) NOT NULL UNIQUE);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10, 2),
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (location_id) REFERENCES location(location_id));
    
    -- assignment 2 
    
USE employee_database;
INSERT INTO departments (department_id, department_name) VALUES
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

INSERT INTO location (location) VALUES
('Chennai'),
('Bangalore'),
('Hyderabad'),
('Pune');

INSERT INTO employees (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);

SELECT * FROM employees;

-- Select distinct salaries from the employees table
SELECT DISTINCT employee_name, salary FROM employees;

-- Display age and salary with aliases Employee_Age and Employee_Salary
SELECT age AS employee_age, salary AS employee_salary FROM employees;

SELECT * FROM employees;

-- Where Clause & Operators: Retrieve employees with salary greater than 50000 and hired before 2016-01-01
SELECT * FROM employees WHERE salary > 50000 AND hire_date < "2016-01-01";

-- Preview matching rows(null) first before updating
SELECT * FROM employees WHERE designation IS NULL;

-- Update missing designations to 'Data Scientist'
UPDATE employees SET designation = "Data Scientist" WHERE designation IS NULL;

-- Find employees sorted by department ID ascending and salary descending
SELECT employee_name, department_id, salary
FROM employees
ORDER BY department_id ASC, salary DESC;

-- Display the first 5 employees hired in the year 2018
SELECT * FROM employees WHERE YEAR(hire_date) = 2018
ORDER BY hire_date ASC LIMIT 5;

-- Calculate the sum of all salaries in the Finance department (department_id = 7)
SELECT SUM(salary) AS total_finance_salary
FROM employees WHERE department_id = 7;

-- Find the minimum age among all employees
SELECT MIN(age) AS minimum_age
FROM employees;

-- GROUP BY: List the maximum salary for each location
SELECT location_id, MAX(salary) AS max_salary_each_location
FROM employees GROUP BY location_id;

SELECT * FROM employees;

-- GROUP BY: Calculate the average salary for each designation containing 'Analyst'
SELECT designation,
AVG(salary) AS average_salary_for_Analyst
FROM employees WHERE designation LIKE '%Analyst%'
GROUP BY designation;
 
 -- HAVING: Find departments with less than 3 employees
SELECT department_id, designation,
COUNT(*) AS employee_count
FROM employees
GROUP BY department_id, designation
HAVING COUNT(*) < 3;

-- HAVING: Find locations with female employees whose average age is below 30
SELECT location_id, AVG(age) AS female_emp_avg_age
FROM employees WHERE gender = 'f' GROUP BY location_id
HAVING AVG(age) < 30;

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM location;

-- Inner join: list employee name, designation, and department name for assigned employees
SELECT e.employee_name,e.designation,d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

-- Left join: list all departments and total employees in each (including 0)
SELECT d.department_name,d.department_id,COUNT(e.employee_id)AS total_employees 
FROM departments d
LEFT JOIN employees e 
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id ASC;

-- Right join: display all locations and assigned employee names (NULL if none)
SELECT l.location AS employees_location, e.employee_name
FROM employees e
RIGHT JOIN location l
ON e.location_id = l.location_id
ORDER BY l.location_id ASC, e.employee_name ASC;