-- IT Company Analytics
-- 01. Data Cleaning & Validation

CREATE DATABASE IT_DB;
USE IT_DB;
SHOW TABLES;

-- Employees
DESCRIBE employees;
ALTER TABLE employees MODIFY Employee_ID VARCHAR(50) NOT NULL PRIMARY KEY;
ALTER TABLE employees MODIFY Employee_Name TEXT NOT NULL;
ALTER TABLE employees MODIFY Gender CHAR(10) NOT NULL;
ALTER TABLE employees MODIFY Age INT NOT NULL;
ALTER TABLE employees MODIFY Email VARCHAR(50) NOT NULL;
ALTER TABLE employees MODIFY Phone_Number VARCHAR(15) NOT NULL;
ALTER TABLE employees MODIFY Department_ID VARCHAR(50) NOT NULL;
ALTER TABLE employees MODIFY Job_Role TEXT NOT NULL;
ALTER TABLE employees MODIFY Joining_Date DATE NOT NULL;
ALTER TABLE employees MODIFY Employment_Type TEXT NOT NULL;
ALTER TABLE employees MODIFY Salary INT NOT NULL;
ALTER TABLE employees MODIFY Employee_Status TEXT NOT NULL;

-- Department
DESCRIBE department;
ALTER TABLE department MODIFY Department_ID VARCHAR(50) NOT NULL PRIMARY KEY;
ALTER TABLE department MODIFY Department_Name TEXT NOT NULL;
ALTER TABLE department MODIFY Manager_ID VARCHAR(50) NOT NULL;
ALTER TABLE department MODIFY Location TEXT NOT NULL;

-- Attendance
DESCRIBE attendance;
ALTER TABLE attendance MODIFY Attendance_ID VARCHAR(50) NOT NULL PRIMARY KEY;
ALTER TABLE attendance MODIFY Employee_ID VARCHAR(50) NOT NULL;
ALTER TABLE attendance MODIFY Attendance_Date DATE NOT NULL;
ALTER TABLE attendance MODIFY Check_In TIME NULL;
ALTER TABLE attendance MODIFY Check_Out TIME NULL;
ALTER TABLE attendance MODIFY Working_Hours DECIMAL(5,2) NULL;
ALTER TABLE attendance MODIFY Overtime_Hours DECIMAL(5,2) NULL;
ALTER TABLE attendance MODIFY Attendance_Status CHAR(50) NOT NULL;

-- Client
DESCRIBE client;
ALTER TABLE client MODIFY Client_ID VARCHAR(50) NOT NULL PRIMARY KEY;
ALTER TABLE client MODIFY Client_Name TEXT NOT NULL;
ALTER TABLE client MODIFY Industry TEXT NOT NULL;
ALTER TABLE client MODIFY Country TEXT NOT NULL;
ALTER TABLE client MODIFY Contract_Start_Date DATE NOT NULL;
ALTER TABLE client MODIFY Client_Status TEXT NOT NULL;

-- Finance
DESCRIBE finance;
ALTER TABLE finance MODIFY Transaction_ID VARCHAR(50) NOT NULL PRIMARY KEY;
ALTER TABLE finance MODIFY Project_ID VARCHAR(50) NOT NULL;
ALTER TABLE finance MODIFY Transaction_Date DATE NOT NULL;
ALTER TABLE finance MODIFY Transaction_Type TEXT NOT NULL;
ALTER TABLE finance MODIFY Amount INT NOT NULL;
ALTER TABLE finance MODIFY Payment_Method TEXT NOT NULL;
ALTER TABLE finance MODIFY Payment_Status TEXT NOT NULL;

-- Performance
DESCRIBE performance;
ALTER TABLE performance MODIFY Review_ID VARCHAR(50) NOT NULL PRIMARY KEY;
ALTER TABLE performance MODIFY Employee_ID VARCHAR(50) NOT NULL;
ALTER TABLE performance MODIFY Review_Date DATE NOT NULL;
ALTER TABLE performance MODIFY Tasks_Completed INT NOT NULL;
ALTER TABLE performance MODIFY Tasks_Pending INT NOT NULL;
ALTER TABLE performance MODIFY Quality_Score INT NOT NULL;
ALTER TABLE performance MODIFY Productivity_Score FLOAT NOT NULL;
ALTER TABLE performance MODIFY Performance_Rating TEXT NOT NULL;

-- Project
DESCRIBE project;
ALTER TABLE project MODIFY Project_ID VARCHAR(50) NOT NULL PRIMARY KEY;
ALTER TABLE project MODIFY Client_ID VARCHAR(50) NOT NULL;
ALTER TABLE project MODIFY Start_Date DATE NOT NULL;
ALTER TABLE project MODIFY End_Date DATE NOT NULL;
ALTER TABLE project MODIFY Deadline_Date DATE NOT NULL;
ALTER TABLE project MODIFY Project_Budget BIGINT NOT NULL;
ALTER TABLE project MODIFY Project_Status TEXT NOT NULL;
ALTER TABLE project MODIFY Priority TEXT NOT NULL;
ALTER TABLE project MODIFY Project_Manager_ID VARCHAR(50) NOT NULL;

-- Project Allocation
DESCRIBE project_allocation;
ALTER TABLE project_allocation MODIFY Allocation_ID VARCHAR(50) NOT NULL PRIMARY KEY;
ALTER TABLE project_allocation MODIFY Employee_ID VARCHAR(50) NOT NULL;
ALTER TABLE project_allocation MODIFY Project_ID VARCHAR(50) NOT NULL;
ALTER TABLE project_allocation MODIFY Allocation_Percentage INT NOT NULL;

-- Preview data
SELECT * FROM employees LIMIT 5;
SELECT * FROM attendance LIMIT 5;
SELECT * FROM client LIMIT 5;
SELECT * FROM department LIMIT 5;
SELECT * FROM finance LIMIT 5;
SELECT * FROM performance LIMIT 5;
SELECT * FROM project LIMIT 5;
SELECT * FROM project_allocation LIMIT 5;

-- Null checks
SELECT
  COUNT(*) - COUNT(employee_id) AS null_emp_id,
  COUNT(*) - COUNT(employee_name) AS null_emp_name,
  COUNT(*) - COUNT(gender) AS null_gender,
  COUNT(*) - COUNT(age) AS null_age,
  COUNT(*) - COUNT(email) AS null_email,
  COUNT(*) - COUNT(phone_number) AS null_number,
  COUNT(*) - COUNT(department_id) AS null_dept_id,
  COUNT(*) - COUNT(job_role) AS null_job_role,
  COUNT(*) - COUNT(joining_date) AS null_joining_date,
  COUNT(*) - COUNT(employment_type) AS null_emp_type,
  COUNT(*) - COUNT(salary) AS null_salary,
  COUNT(*) - COUNT(employee_status) AS null_emp_status
FROM employees;

SELECT attendance_status, COUNT(*) AS total_rows,
       COUNT(check_in) AS check_in_filled,
       COUNT(check_out) AS check_out_filled
FROM attendance
GROUP BY attendance_status;

SELECT * FROM client
WHERE client_id IS NULL OR client_name IS NULL OR industry IS NULL
   OR country IS NULL OR contract_start_date IS NULL OR client_status IS NULL;

SELECT * FROM finance
WHERE transaction_id IS NULL OR project_id IS NULL OR transaction_date IS NULL
   OR transaction_type IS NULL OR amount IS NULL
   OR payment_method IS NULL OR payment_status IS NULL;

SELECT * FROM project
WHERE project_id IS NULL OR client_id IS NULL OR start_date IS NULL
   OR end_date IS NULL OR deadline_date IS NULL OR project_budget IS NULL
   OR project_status IS NULL OR priority IS NULL OR project_manager_id IS NULL;

-- Duplicate checks (primary keys and unique fields only)
SELECT employee_id, COUNT(*) AS cnt FROM employees GROUP BY employee_id HAVING COUNT(*) > 1;
SELECT email, COUNT(*) AS cnt FROM employees GROUP BY email HAVING COUNT(*) > 1;
SELECT phone_number, COUNT(*) AS cnt FROM employees GROUP BY phone_number HAVING COUNT(*) > 1;
SELECT attendance_id, COUNT(*) AS cnt FROM attendance GROUP BY attendance_id HAVING COUNT(*) > 1;
SELECT client_id, COUNT(*) AS cnt FROM client GROUP BY client_id HAVING COUNT(*) > 1;
SELECT department_id, COUNT(*) AS cnt FROM department GROUP BY department_id HAVING COUNT(*) > 1;
SELECT transaction_id, COUNT(*) AS cnt FROM finance GROUP BY transaction_id HAVING COUNT(*) > 1;
SELECT review_id, COUNT(*) AS cnt FROM performance GROUP BY review_id HAVING COUNT(*) > 1;
SELECT project_id, COUNT(*) AS cnt FROM project GROUP BY project_id HAVING COUNT(*) > 1;
SELECT allocation_id, COUNT(*) AS cnt FROM project_allocation GROUP BY allocation_id HAVING COUNT(*) > 1;