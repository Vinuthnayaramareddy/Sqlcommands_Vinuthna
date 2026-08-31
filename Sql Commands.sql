-- 24/8/2026 & 28/8/26

CREATE DATABASE company_db;
USE company_db;
SHOW DATABASES;

USE company_db;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT UNSIGNED,
    salary DECIMAL(10,2),
    joined DATE
);


CREATE TABLE users(
id INT PRIMARY KEY,
emial VARCHAR(100) UNIQUE
);


CREATE TABLE accounts(
username VARCHAR(30) BINARY
);

CREATE TABLE products (
stock INT UNSIGNED
);

CREATE TABLE invoices(
code INT(6) ZEROFILL
);
SHOW TABLES;  

-- inner join

CREATE TABLE employees_join (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT
);

INSERT INTO employees_join (emp_id, emp_name, dept_id)
VALUES
(1, 'Rahul', 101),
(2, 'Priya', 102),
(3, 'Arun', 101),
(4, 'Sneha', 103);

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees_join e
INNER JOIN departments_join d
ON e.dept_id = d.dept_id;


-- right join

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees_join e
RIGHT JOIN departments_join d
ON e.dept_id = d.dept_id;

-- left join

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees_join e
LEFT JOIN departments_join d
ON e.dept_id = d.dept_id;

-- FULL OUTER JOIN equivalent

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees_join e
LEFT JOIN departments_join d
ON e.dept_id = d.dept_id

UNION

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees_join e
RIGHT JOIN departments_join d
ON e.dept_id = d.dept_id;

-- CROSS JOIN 

SELECT
    e.emp_id,
    e.emp_name,
    d.dept_name
FROM employees_join e
CROSS JOIN departments_join d

-- SELF JOIN

 
 





CREATE TABLE employees_salaryy (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    dept VARCHAR(50),
    salary DECIMAL(10,2)
);


INSERT INTO employees_salaryy (emp_id, name, dept, salary)
VALUES
(1, 'Alice', 'IT', 60000),
(2, 'Bob', 'IT', 55000),
(3, 'Charlie', 'HR', 50000),
(4, 'Diana', 'HR', 52000),
(5, 'Evan', 'Finance', 70000);

SELECT dept, COUNT(*) employees_Count
FROM employees_salaryy
GROUP BY dept;

SELECT dept, COUNT(*) AS employees_count
FROM employees_salary
WHERE salary = 50000
GROUP BY dept;

SELECT dept, COUNT(*) AS employees_count
FROM employees_salary
WHERE salary > 50000
GROUP BY dept;

-- sum()

SELECT dept,SUM(salary)AS TOTAL_salary
FROM employees_salary
GROUP BY dept;

SELECT dept, AVG(salary)AS Avg_salary
FROM employees_salary
GROUP BY dept;

SELECT
    dept,
    MAX(salary) AS MAX_salary,
    MIN(salary) AS MIN_salary
FROM employees_salary
GROUP BY dept;

-- 28/8/26
-- create a table employess
USE company_db;

CREATE TABLE employee_details (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    dept_name VARCHAR(50),
    hire_date DATE,
    salary DECIMAL(10,2),
    phone_number VARCHAR(15),
    email_id VARCHAR(100)
);
-- inserting values
INSERT INTO employee_details
(emp_id, emp_name, dept_id, dept_name, hire_date, salary, phone_number, email_id)
VALUES
(1, 'Alice', 101, 'IT', '2023-01-15', 60000, '9876543210', 'alice@gmail.com'),
(2, 'Bob', 102, 'HR', '2022-06-20', 55000, '9876543211', 'bob@gmail.com'),
(3, 'Charlie', 101, 'IT', '2024-03-10', 50000, '9876543212', 'charlie@gmail.com'),
(4, 'Diana', 103, 'Finance', '2021-11-05', 70000, '9876543213', 'diana@gmail.com'),
(5, 'Evan', 102, 'HR', '2023-08-12', 52000, '9876543214', 'evan@gmail.com');

-- MIN SALARY

SELECT dept_id, MIN(salary) AS min_salary
FROM employee_details
WHERE hire_date > '2020-01-01'
GROUP BY dept_id
HAVING MIN(salary) > 60000;

-- AVG salary

SELECT dept_id, AVG(salary) AS avg_salary
FROM employee_details
WHERE hire_date > '2020-01-01'
GROUP BY dept_id
HAVING AVG(salary) > 60000;


USE company_db;

CREATE TABLE my_categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

CREATE TABLE my_products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    price DECIMAL(10,2)
);

CREATE TABLE my_order_details (
    order_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2)
);



ALTER TABLE my_order_details
ADD category_id INT;

INSERT INTO my_categories (category_id, category_name)
VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Books');

INSERT INTO my_order_details
(order_id, product_id, category_id, quantity, price)
VALUES
(101, 1, 1, 2, 50000),
(102, 2, 1, 1, 30000),
(103, 3, 2, 3, 1000),
(104, 4, 3, 2, 500);

SELECT
    c.category_name,
    SUM(o.quantity * o.price) AS total_sales
FROM my_categories c
INNER JOIN my_order_details o
    ON c.category_id = o.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_sales DESC;

-- 29/8/26

CREATE DATABASE CollegeDB;

USE CollegeDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    department VARCHAR(50),
    email VARCHAR(100)
);

INSERT INTO Students (student_id, student_name, age, department, email)
VALUES
(1, 'Vinuthna', 20, 'CSE', 'vinuthna@gmail.com'),
(2, 'Sravani', 21, 'IT', 'sravani@gmail.com'),
(3, 'Asha', 20, 'CSE', 'asha@gmail.com'),
(4, 'Pavitra', 22, 'IT', 'pavitra@gmail.com'),
(5, 'Rasmitha', 21, 'CSE', 'rasmitha@gmail.com');

SELECT * FROM Students;



CREATE DATABASE LibraryDB;

USE LibraryDB;
-- BOOK
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    category VARCHAR(50),
    published_year INT
);

-- member
CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15)
);

-- borrowing
CREATE TABLE Borrowing (
    borrow_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    borrow_date DATE,
    return_date DATE
);
-- books
INSERT INTO Books
(book_id, title, author, category, published_year)
VALUES
(1, 'The Alchemist', 'Paulo Coelho', 'Fiction', 1988),
(2, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 1999),
(3, 'Harry Potter', 'J.K. Rowling', 'Fantasy', 1997),
(4, 'Atomic Habits', 'James Clear', 'Self Help', 2018),
(5, 'The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937);

INSERT INTO Members
(member_id, member_name, email, phone)
VALUES
(101, 'Vinuthna', 'vinuthna@gmail.com', '9876543210'),
(102, 'Sravani', 'sravani@gmail.com', '9876543211'),
(103, 'Asha', 'asha@gmail.com', '9876543212'),
(104, 'Pavitra', 'pavitra@gmail.com', '9876543213'),
(105, 'Rasmitha', 'rasmitha@gmail.com', '9876543214');

INSERT INTO Borrowing
(borrow_id, book_id, member_id, borrow_date, return_date)
VALUES
(1001, 1, 101, '2026-08-01', '2026-08-15'),
(1002, 2, 102, '2026-08-03', '2026-08-17'),
(1003, 3, 103, '2026-08-05', '2026-08-19'),
(1004, 4, 104, '2026-08-07', '2026-08-21'),
(1005, 5, 105, '2026-08-10', '2026-08-24');

SELECT * FROM Books;

SELECT * FROM Members;

SELECT * FROM Borrowing;



CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    age INT,
    disease VARCHAR(100),
    phone VARCHAR(15)
);

INSERT INTO Patients VALUES
(1, 'Vinuthna', 21, 'Fever', '9876543210'),
(2, 'Sravani', 22, 'Cold', '9876543211'),
(3, 'Asha', 20, 'Headache', '9876543212'),
(4, 'Pavitra', 23, 'Diabetes', '9876543213'),
(5, 'Rasmitha', 21, 'Allergy', '9876543214');

SELECT * FROM Patients;

CREATE DATABASE BankDB;
USE BankDB;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    account_type VARCHAR(30),
    balance DECIMAL(10,2),
    phone VARCHAR(15)
);

INSERT INTO Customers VALUES
(1, 'Vinuthna', 'Savings', 50000.00, '9876543210'),
(2, 'Sravani', 'Current', 75000.00, '9876543211'),
(3, 'Asha', 'Savings', 45000.00, '9876543212'),
(4, 'Pavitra', 'Savings', 60000.00, '9876543213'),
(5, 'Rasmitha', 'Current', 80000.00, '9876543214');

SELECT * FROM Customers;


CREATE DATABASE EcommerceDB;
USE EcommerceDB;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

INSERT INTO Products VALUES
(1, 'Laptop', 'Electronics', 60000.00, 10),
(2, 'Mobile', 'Electronics', 25000.00, 20),
(3, 'Shoes', 'Fashion', 3000.00, 15),
(4, 'Watch', 'Accessories', 5000.00, 12),
(5, 'Backpack', 'Bags', 2000.00, 25);

SELECT * FROM Products;


CREATE DATABASE HospitalDB;
CREATE DATABASE BankDB;
CREATE DATABASE EcommerceDB;
CREATE DATABASE CollegeDB;

USE HospitalDB;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    age INT,
    disease VARCHAR(100)
);

SELECT DATABASE();

SHOW DATABASES;



-- employee table 

CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Age INT,
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    Joining_Date DATE,
    Email VARCHAR(100)
);


CREATE DATABASE CollegeManagement;

USE CollegeManagement;

CREATE TABLE Students (
    Student_ID INT UNSIGNED PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15) UNIQUE,
    Age INT UNSIGNED,
    Department VARCHAR(50) NOT NULL,
    Year INT UNSIGNED,
    CGPA DECIMAL(3,2)
);

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(1, 'Vinuthna', 'vinuthna@gmail.com', '9876543210', 21, 'CSE', 3, 8.75),
(2, 'Sravani', 'sravani@gmail.com', '9876543211', 20, 'ECE', 2, 8.20),
(3, 'Asha', 'asha@gmail.com', '9876543212', 22, 'CSE', 4, 9.10),
(4, 'Pavitra', 'pavitra@gmail.com', '9876543213', 21, 'IT', 3, 7.85),
(5, 'Rasmitha', 'rasmitha@gmail.com', '9876543214', 20, 'CSE', 2, 8.60),
(6, 'Anjali', 'anjali@gmail.com', '9876543215', 23, 'ECE', 4, 9.25),
(7, 'Kavya', 'kavya@gmail.com', '9876543216', 22, 'IT', 3, 8.05),
(8, 'Sneha', 'sneha@gmail.com', '9876543217', 19, 'CSE', 1, 7.95),
(9, 'Divya', 'divya@gmail.com', '9876543218', 21, 'EEE', 3, 8.45),
(10, 'Harika', 'harika@gmail.com', '9876543219', 22, 'CSE', 4, 9.00);

SELECT * FROM Students;

SELECT * FROM Students
WHERE Department = 'CSE';

SELECT * FROM Students
WHERE CGPA > 8;

SELECT * FROM Students
WHERE Age > 20;

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(1, 'Rahul', 'rahul@gmail.com', '9876543220', 21, 'CSE', 3, 8.50);

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(11, 'Rahul', 'vinuthna@gmail.com', '9876543221', 21, 'CSE', 3, 8.50);

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(12, NULL, 'newstudent@gmail.com', '9876543222', 21, 'CSE', 3, 8.50);

INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(13, 'Rohit', 'rohit@gmail.com', '9876543223', -20, 'CSE', 3, 8.50);

ALTER TABLE Students
ADD Address VARCHAR(150);

DESCRIBE Students;


-- student table

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Department_ID INT
);
INSERT INTO Student (Student_ID, Student_Name, Department_ID)
VALUES
(101, 'Rahul', 10),
(102, 'Priya', 20),
(103, 'Ravi', 10),
(104, 'Anu', 30),
(105, 'Kiran', NULL);

CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50)
);

INSERT INTO Departments (Department_ID, Department_Name)
VALUES
(10, 'CSE'),
(20, 'ECE'),
(30, 'EEE'),
(40, 'MECH');

SELECT * FROM Student;
SELECT * FROM Departments;

SELECT
    Student.Student_ID,
    Student.Student_Name,
    Departments.Department_Name
FROM Student
INNER JOIN Departments
ON Student.Department_ID = Departments.Department_ID;

SELECT
    s.Student_ID,
    s.Student_Name,
    s.Department_ID,
    d.Department_Name
FROM Student s
INNER JOIN Departments d
ON s.Department_ID = d.Department_ID;


-- left join

SELECT
    d.Department_ID,
    d.Department_Name,
    s.Student_ID,
    s.Student_Name
FROM Departments d
LEFT JOIN Student s
ON d.Department_ID = s.Department_ID;

-- Right join

SELECT
    d.Department_ID,
    d.Department_Name,
    s.Student_ID,
    s.Student_Name
FROM Student s
RIGHT JOIN Departments d
ON s.Department_ID = d.Department_ID;

SELECT
    s.Student_ID,
    s.Student_Name,
    d.Department_ID,
    d.Department_Name
FROM Student s
LEFT JOIN Departments d
ON s.Department_ID = d.Department_ID;

SELECT
    s.Student_ID,
    s.Student_Name,
    d.Department_ID,
    d.Department_Name
FROM Student s
RIGHT JOIN Departments d
ON s.Department_ID = d.Department_ID;

SELECT
    s.Student_ID,
    s.Student_Name,
    d.Department_ID,
    d.Department_Name
FROM Student s
LEFT JOIN Departments d
ON s.Department_ID = d.Department_ID

UNION

SELECT
    s.Student_ID,
    s.Student_Name,
    d.Department_ID,
    d.Department_Name
FROM Student s
RIGHT JOIN Departments d
ON s.Department_ID = d.Department_ID;


CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50),
    Manager_ID INT
);

INSERT INTO Employees (Employee_ID, Employee_Name, Manager_ID)
VALUES
(1, 'Arun', NULL),
(2, 'Ravi', 1),
(3, 'Priya', 1),
(4, 'Kiran', 2);

SELECT * FROM Employees;

SELECT
    e.Employee_Name AS Employee_Name,
    m.Employee_Name AS Manager_Name
FROM Employees e
LEFT JOIN Employees m
ON e.Manager_ID = m.Employee_ID;

---- 
CREATE TABLE Studentss (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Department_ID INT
);

CREATE TABLE Departmentss (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50)
);

CREATE TABLE Courses (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50),
    Department_ID INT
);

CREATE TABLE Enrollments (
    Student_ID INT,
    Course_ID INT
);

INSERT INTO Departmentss VALUES
(10, 'CSE'),
(20, 'ECE'),
(30, 'EEE');

INSERT INTO Studentss VALUES
(101, 'Rahul', 10),
(102, 'Priya', 20),
(103, 'Ravi', 10),
(104, 'Anu', 30);

INSERT INTO Courses VALUES
(201, 'DBMS', 10),
(202, 'Java', 10),
(203, 'Digital Electronics', 20),
(204, 'Electrical Circuits', 30);

INSERT INTO Enrollments VALUES
(101, 201),
(101, 202),
(102, 203),
(103, 201),
(104, 204);

SELECT
    s.Student_Name,
    d.Department_Name,
    c.Course_Name
FROM Students s
JOIN Departments d
    ON s.Department_ID = d.Department_ID
JOIN Enrollments e
    ON s.Student_ID = e.Student_ID
JOIN Courses c
    ON e.Course_ID = c.Course_ID;
    
    DESCRIBE Students;
    
    DROP TABLE Students;
    
    CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Department_ID INT
);

INSERT INTO Students VALUES
(101, 'Rahul', 10),
(102, 'Priya', 20),
(103, 'Ravi', 10),
(104, 'Anu', 30);

SELECT
    s.Student_Name,
    d.Department_Name,
    c.Course_Name
FROM Students s
JOIN Departments d
    ON s.Department_ID = d.Department_ID
JOIN Enrollments e
    ON s.Student_ID = e.Student_ID
JOIN Courses c
    ON e.Course_ID = c.Course_ID;
    
    
    -- creating employee table
    CREATE TABLE Employees_Agg (
    Employee_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(20),
    Salary INT
);

-- inserting values into table 
INSERT INTO Employees_Agg
VALUES
(1, 'Arun', 'CSE', 50000),
(2, 'Ravi', 'CSE', 60000),
(3, 'Priya', 'ECE', 55000),
(4, 'Kiran', 'ECE', 65000),
(5, 'Anu', 'CSE', 70000);

SELECT * FROM Employees_Agg;

-- count()

SELECT COUNT(*) AS Total_Employees
FROM Employees_Agg;

SELECT COUNT(*) AS CSE_Employees
FROM Employees_Agg
WHERE Department = 'CSE';

SELECT COUNT(*) AS ECE_Employees
FROM Employees_Agg
WHERE Department = 'ECE';

SELECT COUNT(*) AS Employees_Above_60000
FROM Employees_Agg
WHERE Salary > 60000;

-- sum()

SELECT SUM(Salary) AS Total_Salary
FROM Employees_Agg;

SELECT SUM(Salary) AS CSE_Total_Salary
FROM Employees_Agg
WHERE Department = 'CSE';

SELECT SUM(Salary) AS ECE_Total_Salary
FROM Employees_Agg
WHERE Department = 'ECE';

SELECT
    Department,
    SUM(Salary) AS Total_Salary
FROM Employees_Agg
GROUP BY Department
ORDER BY Total_Salary DESC
LIMIT 1;

-- avg()

SELECT AVG(Salary) AS Average_Salary
FROM Employees_Agg;

SELECT AVG(Salary) AS CSE_Average_Salary
FROM Employees_Agg
WHERE Department = 'CSE';

SELECT AVG(Salary) AS ECE_Average_Salary
FROM Employees_Agg
WHERE Department = 'ECE';

-- Min()

SELECT MIN(Salary) AS Lowest_Salary
FROM Employees_Agg;

SELECT MIN(Salary) AS Lowest_CSE_Salary
FROM Employees_Agg
WHERE Department = 'CSE';

SELECT MIN(Salary) AS Lowest_ECE_Salary
FROM Employees_Agg
WHERE Department = 'ECE';

-- MAX()

SELECT MAX(Salary) AS Highest_Salary
FROM Employees_Agg;

SELECT MAX(Salary) AS Highest_CSE_Salary
FROM Employees_Agg
WHERE Department = 'CSE';

SELECT MAX(Salary) AS Highest_ECE_Salary
FROM Employees_Agg
WHERE Department = 'ECE';

SELECT
    Name,
    Department,
    Salary
FROM Employees_Agg
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employees_Agg
);

SELECT
    d.Department_Name,
    COUNT(e.Employee_ID) AS Number_of_Employees,
    AVG(e.Salary) AS Average_Salary,
    SUM(e.Salary) AS Total_Salary,
    MAX(e.Salary) AS Highest_Salary,
    MIN(e.Salary) AS Lowest_Salary
FROM Departments d
LEFT JOIN Employees_Agg e
    ON d.Department_Name = e.Department
GROUP BY d.Department_Name;