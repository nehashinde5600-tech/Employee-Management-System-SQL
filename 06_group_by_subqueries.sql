-- =========================================================
-- GROUP BY, HAVING, aggregate functions and subqueries
-- =========================================================

USE employee_management;

-- 1. Total employees in each department
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM Department d
LEFT JOIN Employee e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_employees DESC;

-- 2. Average salary by department
SELECT
    d.department_name,
    ROUND(AVG(e.salary), 2) AS average_salary
FROM Department d
INNER JOIN Employee e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 3. Departments with average salary greater than 50000
SELECT
    d.department_name,
    ROUND(AVG(e.salary), 2) AS average_salary
FROM Department d
INNER JOIN Employee e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING AVG(e.salary) > 50000;

-- 4. Salary summary
SELECT
    COUNT(*) AS employee_count,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    SUM(salary) AS total_salary
FROM Employee;

-- 5. Employees earning more than the company average
SELECT employee_id, first_name, last_name, salary
FROM Employee
WHERE salary > (
    SELECT AVG(salary)
    FROM Employee
)
ORDER BY salary DESC;

-- 6. Second-highest distinct salary
SELECT MAX(salary) AS second_highest_salary
FROM Employee
WHERE salary < (
    SELECT MAX(salary)
    FROM Employee
);

-- 7. Highest-paid employee in each department
SELECT
    d.department_name,
    e.first_name,
    e.last_name,
    e.salary
FROM Employee e
INNER JOIN Department d
    ON e.department_id = d.department_id
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM Employee e2
    WHERE e2.department_id = e.department_id
)
ORDER BY d.department_name;

-- 8. Attendance count by status
SELECT
    status,
    COUNT(*) AS total_records
FROM Attendance
GROUP BY status
ORDER BY total_records DESC;

-- 9. Employees with more than one attendance record
SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    COUNT(a.attendance_id) AS attendance_records
FROM Employee e
INNER JOIN Attendance a
    ON e.employee_id = a.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name
HAVING COUNT(a.attendance_id) > 1;
