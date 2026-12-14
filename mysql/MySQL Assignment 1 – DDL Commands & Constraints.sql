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
    
    