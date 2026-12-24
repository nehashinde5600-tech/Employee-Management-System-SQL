-- =========================================================
-- Final project reports
-- =========================================================

USE employee_management;

-- Report 1: Employee directory
SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.email,
    e.job_title,
    d.department_name,
    e.hire_date,
    e.salary
FROM Employee e
INNER JOIN Department d
    ON e.department_id = d.department_id
ORDER BY e.employee_id;

-- Report 2: Department salary and headcount summary
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count,
    COALESCE(SUM(e.salary), 0) AS total_monthly_salary,
    ROUND(AVG(e.salary), 2) AS average_salary
FROM Department d
LEFT JOIN Employee e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_monthly_salary DESC;

-- Report 3: Attendance summary by employee
SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    SUM(a.status = 'Present') AS present_days,
    SUM(a.status = 'Absent') AS absent_days,
    SUM(a.status = 'Leave') AS leave_days,
    SUM(a.status = 'Work From Home') AS work_from_home_days
FROM Employee e
LEFT JOIN Attendance a
    ON e.employee_id = a.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name
ORDER BY e.employee_id;

-- Report 4: Employees hired in each year
SELECT
    YEAR(hire_date) AS hiring_year,
    COUNT(*) AS employees_hired
FROM Employee
GROUP BY YEAR(hire_date)
ORDER BY hiring_year;
