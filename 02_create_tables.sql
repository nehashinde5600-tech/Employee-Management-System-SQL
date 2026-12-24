-- =========================================================
-- Create tables: Department, Employee, Attendance
-- Run after 01_create_database.sql
-- =========================================================

USE employee_management;

-- Department master table
CREATE TABLE IF NOT EXISTS Department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);

-- Employee details table
CREATE TABLE IF NOT EXISTS Employee (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(20),
    hire_date DATE NOT NULL,
    job_title VARCHAR(80) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    department_id INT NOT NULL,
    manager_id INT NULL,
    CONSTRAINT chk_employee_salary CHECK (salary >= 0),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id)
        REFERENCES Department(department_id),
    CONSTRAINT fk_employee_manager
        FOREIGN KEY (manager_id)
        REFERENCES Employee(employee_id)
        ON DELETE SET NULL
);

-- Attendance records table
CREATE TABLE IF NOT EXISTS Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Leave', 'Work From Home') NOT NULL,
    check_in TIME NULL,
    check_out TIME NULL,
    CONSTRAINT fk_attendance_employee
        FOREIGN KEY (employee_id)
        REFERENCES Employee(employee_id)
        ON DELETE CASCADE,
    CONSTRAINT uq_employee_attendance_date
        UNIQUE (employee_id, attendance_date)
);

-- Helpful indexes for common searches and joins
CREATE INDEX idx_employee_department ON Employee(department_id);
CREATE INDEX idx_attendance_date ON Attendance(attendance_date);

SHOW TABLES;
DESCRIBE Department;
DESCRIBE Employee;
DESCRIBE Attendance;
