-- =========================================================
-- Basic SQL queries: SELECT, WHERE, LIKE, BETWEEN, IN,
-- ORDER BY, LIMIT, UPDATE and DELETE examples
-- =========================================================

USE employee_management;

-- 1. Display all employees
SELECT * FROM Employee;

-- 2. Display selected employee columns
SELECT employee_id, first_name, last_name, job_title, salary
FROM Employee;

-- 3. Employees earning more than 50000
SELECT *
FROM Employee
WHERE salary > 50000;

-- 4. Employees with salary between 40000 and 60000
SELECT *
FROM Employee
WHERE salary BETWEEN 40000 AND 60000;

-- 5. Employees in selected departments
SELECT *
FROM Employee
WHERE department_id IN (1, 3);

-- 6. Employees whose first name starts with 'A'
SELECT *
FROM Employee
WHERE first_name LIKE 'A%';

-- 7. Sort employees by salary, highest first
SELECT first_name, last_name, salary
FROM Employee
ORDER BY salary DESC;

-- 8. Show the five highest-paid employees
SELECT first_name, last_name, salary
FROM Employee
ORDER BY salary DESC
LIMIT 5;

-- 9. Find employees hired after 1 January 2023
SELECT *
FROM Employee
WHERE hire_date > '2023-01-01';

-- 10. Count all employees
SELECT COUNT(*) AS total_employees
FROM Employee;

-- UPDATE example (run only when you want to change the data)
-- UPDATE Employee
-- SET salary = 58000
-- WHERE employee_id = 1;

-- DELETE example (kept commented to protect sample data)
-- DELETE FROM Employee
-- WHERE employee_id = 20;
