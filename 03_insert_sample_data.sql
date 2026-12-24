-- =========================================================
-- Insert sample departments, employees and attendance
-- Run after 02_create_tables.sql
-- =========================================================

USE employee_management;

INSERT INTO Department (department_name, location) VALUES
('IT', 'Pune'),
('HR', 'Mumbai'),
('Finance', 'Pune'),
('Marketing', 'Nashik'),
('Operations', 'Aurangabad');

-- Insert employees without manager references first
INSERT INTO Employee
(first_name, last_name, email, phone, hire_date, job_title, salary, department_id)
VALUES
('Rahul', 'Sharma', 'rahul.sharma@example.com', '9000000001', '2023-01-10', 'Software Engineer', 55000.00, 1),
('Priya', 'Patil', 'priya.patil@example.com', '9000000002', '2022-06-15', 'HR Executive', 42000.00, 2),
('Amit', 'Deshmukh', 'amit.deshmukh@example.com', '9000000003', '2021-03-20', 'Senior Developer', 78000.00, 1),
('Sneha', 'Kulkarni', 'sneha.kulkarni@example.com', '9000000004', '2023-09-01', 'Accountant', 46000.00, 3),
('Neha', 'Joshi', 'neha.joshi@example.com', '9000000005', '2024-02-12', 'Marketing Executive', 38000.00, 4),
('Rohan', 'Jadhav', 'rohan.jadhav@example.com', '9000000006', '2022-11-05', 'Database Administrator', 65000.00, 1),
('Pooja', 'Shinde', 'pooja.shinde@example.com', '9000000007', '2024-04-18', 'Recruiter', 40000.00, 2),
('Karan', 'More', 'karan.more@example.com', '9000000008', '2020-08-25', 'Finance Manager', 82000.00, 3),
('Anjali', 'Pawar', 'anjali.pawar@example.com', '9000000009', '2023-07-07', 'Content Specialist', 41000.00, 4),
('Siddharth', 'Kale', 'siddharth.kale@example.com', '9000000010', '2021-12-13', 'Operations Executive', 48000.00, 5),
('Meera', 'Gaikwad', 'meera.gaikwad@example.com', '9000000011', '2022-05-09', 'QA Engineer', 52000.00, 1),
('Akash', 'Chavan', 'akash.chavan@example.com', '9000000012', '2024-01-22', 'HR Assistant', 32000.00, 2),
('Isha', 'Bhosale', 'isha.bhosale@example.com', '9000000013', '2020-10-30', 'Financial Analyst', 61000.00, 3),
('Nikhil', 'Wagh', 'nikhil.wagh@example.com', '9000000014', '2023-05-16', 'Digital Marketer', 44000.00, 4),
('Aarti', 'Kadam', 'aarti.kadam@example.com', '9000000015', '2022-02-14', 'Operations Analyst', 50000.00, 5),
('Om', 'Pawar', 'om.pawar@example.com', '9000000016', '2024-06-03', 'Junior Developer', 36000.00, 1),
('Kavita', 'Mane', 'kavita.mane@example.com', '9000000017', '2021-04-11', 'HR Manager', 72000.00, 2),
('Saurabh', 'Patil', 'saurabh.patil@example.com', '9000000018', '2022-09-19', 'Senior Accountant', 67000.00, 3),
('Riya', 'Shah', 'riya.shah@example.com', '9000000019', '2023-11-27', 'Marketing Analyst', 47000.00, 4),
('Dev', 'Thorat', 'dev.thorat@example.com', '9000000020', '2021-07-21', 'Operations Manager', 75000.00, 5);

-- Set managers after all employees have been inserted
UPDATE Employee SET manager_id = 3 WHERE employee_id IN (1, 6, 11, 16);
UPDATE Employee SET manager_id = 17 WHERE employee_id IN (2, 7, 12);
UPDATE Employee SET manager_id = 8 WHERE employee_id IN (4, 13, 18);
UPDATE Employee SET manager_id = 14 WHERE employee_id IN (5, 9, 19);
UPDATE Employee SET manager_id = 20 WHERE employee_id IN (10, 15);

-- Sample attendance records
INSERT INTO Attendance
(employee_id, attendance_date, status, check_in, check_out)
VALUES
(1, '2026-12-01', 'Present', '09:05:00', '18:00:00'),
(2, '2026-12-01', 'Present', '09:15:00', '18:05:00'),
(3, '2026-12-01', 'Work From Home', '09:00:00', '18:10:00'),
(4, '2026-12-01', 'Absent', NULL, NULL),
(5, '2026-12-01', 'Leave', NULL, NULL),
(6, '2026-12-01', 'Present', '08:55:00', '17:55:00'),
(7, '2026-12-01', 'Present', '09:10:00', '18:00:00'),
(8, '2026-12-01', 'Present', '09:00:00', '18:20:00'),
(9, '2026-12-01', 'Work From Home', '09:20:00', '18:00:00'),
(10, '2026-12-01', 'Present', '09:00:00', '18:00:00'),
(11, '2026-12-02', 'Present', '09:02:00', '18:00:00'),
(12, '2026-12-02', 'Absent', NULL, NULL),
(13, '2026-12-02', 'Present', '09:12:00', '18:15:00'),
(14, '2026-12-02', 'Present', '09:00:00', '18:00:00'),
(15, '2026-12-02', 'Leave', NULL, NULL),
(16, '2026-12-02', 'Present', '09:08:00', '18:00:00'),
(17, '2026-12-02', 'Work From Home', '09:00:00', '18:00:00'),
(18, '2026-12-02', 'Present', '09:05:00', '18:05:00'),
(19, '2026-12-02', 'Present', '09:10:00', '18:00:00'),
(20, '2026-12-02', 'Present', '08:50:00', '18:10:00');

SELECT COUNT(*) AS total_departments FROM Department;
SELECT COUNT(*) AS total_employees FROM Employee;
SELECT COUNT(*) AS total_attendance_records FROM Attendance;
