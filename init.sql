CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

CREATE TABLE IF NOT EXISTS employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO employees (name, department, salary) VALUES
('Ravi', 'IT', 55000),
('Priya', 'HR', 48000),
('Amit', 'Finance', 62000),
('Sneha', 'IT', 59000),
('Arjun', 'Marketing', 53000),
('Neha', 'HR', 47000),
('Karan', 'Finance', 71000),
('Meera', 'IT', 66000),
('Vikram', 'Marketing', 52000),
('Anjali', 'Finance', 68000);

DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartment(IN dept_name VARCHAR(50))
BEGIN
    SELECT * FROM employees WHERE department = dept_name;
END //

DELIMITER ;