-- =========================================================
-- JOIN practice queries
-- =========================================================

USE employee_management;

-- 1. INNER JOIN: employees with their department names
SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.job_title,
    d.department_name
FROM Employee e
INNER JOIN Department d
    ON e.department_id = d.department_id
ORDER BY e.employee_id;

-- 2. LEFT JOIN: show all departments, including departments
--    that currently have no employees
SELECT
    d.department_name,
    e.employee_id,
    e.first_name,
    e.last_name
FROM Department d
LEFT JOIN Employee e
    ON d.department_id = e.department_id
ORDER BY d.department_name;

-- 3. Self JOIN: show each employee and their manager
SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    CONCAT(m.first_name, ' ', m.last_name) AS manager_name
FROM Employee e
LEFT JOIN Employee m
    ON e.manager_id = m.employee_id
ORDER BY e.employee_id;

-- 4. Attendance with employee names
SELECT
    a.attendance_date,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    a.status,
    a.check_in,
    a.check_out
FROM Attendance a
INNER JOIN Employee e
    ON a.employee_id = e.employee_id
ORDER BY a.attendance_date, e.employee_id;
