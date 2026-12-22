-- IT Company Analytics
-- 02. Analysis Queries

USE IT_DB;

-- 1. Highest paying departments
SELECT d.department_name, AVG(e.salary) AS avg_salary, COUNT(*) AS total_emp
FROM employees e
JOIN department d ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY avg_salary DESC;

-- 2. Employees in each department and job role
SELECT job_role, COUNT(*) AS total
FROM employees
GROUP BY job_role
ORDER BY total DESC;

-- 3. Salary vs experience
SELECT
  TIMESTAMPDIFF(YEAR, joining_date, CURDATE()) AS experience_years,
  AVG(salary) AS avg_salary,
  COUNT(*) AS total_emp
FROM employees
GROUP BY experience_years
ORDER BY experience_years;

-- 4. Top earner in each department
WITH ranked AS (
  SELECT employee_id, employee_name, salary, department_id,
  RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS salary_rank
  FROM employees
)
SELECT * FROM ranked WHERE salary_rank = 1;

-- 5. Attendance status distribution
SELECT attendance_status, COUNT(*) AS total
FROM attendance
GROUP BY attendance_status;

-- 6. Department with highest absentee percentage
SELECT
  e.department_id,
  COUNT(*) AS total_records,
  SUM(CASE WHEN a.attendance_status = 'Absent' THEN 1 ELSE 0 END) AS absent_count,
  ROUND(SUM(CASE WHEN a.attendance_status = 'Absent' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS absent_percentage
FROM employees e
JOIN attendance a ON e.employee_id = a.employee_id
GROUP BY e.department_id
ORDER BY absent_percentage DESC;

-- 7. Average overtime by department
SELECT e.department_id, ROUND(AVG(a.overtime_hours), 2) AS avg_overtime
FROM employees e
JOIN attendance a ON e.employee_id = a.employee_id
GROUP BY e.department_id
ORDER BY avg_overtime DESC;

-- 8. Top 5 performers
SELECT employee_id, tasks_completed, quality_score, productivity_score, performance_rating
FROM performance
ORDER BY productivity_score DESC
LIMIT 5;

-- 9. Employees with more pending tasks
SELECT employee_id, tasks_pending
FROM performance
WHERE tasks_pending > 3
ORDER BY tasks_pending DESC;

-- 10. Performance rating distribution
SELECT performance_rating, COUNT(*) AS total_emp
FROM performance
GROUP BY performance_rating
ORDER BY total_emp DESC;

-- 11. Productivity category using CASE
SELECT employee_id, productivity_score,
CASE
  WHEN productivity_score >= 90 THEN 'Excellent'
  WHEN productivity_score >= 75 THEN 'Good'
  ELSE 'Needs Improvement'
END AS performance_category
FROM performance
LIMIT 10;

-- 12. Attendance vs productivity
SELECT a.attendance_status, AVG(p.productivity_score) AS avg_productivity
FROM attendance a
JOIN performance p ON a.employee_id = p.employee_id
GROUP BY a.attendance_status;

-- 13. Projects by status and priority
SELECT project_status, priority, COUNT(*) AS total_projects
FROM project
GROUP BY project_status, priority
ORDER BY total_projects DESC;

-- 14. Delayed projects (ended after deadline)
SELECT project_id, client_id, deadline_date, end_date,
       DATEDIFF(end_date, deadline_date) AS delay_days, project_status
FROM project
WHERE end_date > deadline_date
ORDER BY delay_days DESC;

-- 15. Total project budget by client
SELECT c.client_name, c.industry, COUNT(p.project_id) AS total_projects,
       SUM(p.project_budget) AS total_budget
FROM client c
JOIN project p ON c.client_id = p.client_id
GROUP BY c.client_name, c.industry
ORDER BY total_budget DESC;

-- 16. Clients by industry and country
SELECT industry, country, COUNT(*) AS total_clients
FROM client
GROUP BY industry, country
ORDER BY total_clients DESC;

-- 17. Revenue and payment status from finance
SELECT transaction_type, payment_status, COUNT(*) AS total_transactions,
       SUM(amount) AS total_amount
FROM finance
GROUP BY transaction_type, payment_status
ORDER BY total_amount DESC;

-- 18. Pending payments by project
SELECT project_id, SUM(amount) AS pending_amount, COUNT(*) AS pending_transactions
FROM finance
WHERE payment_status = 'Pending'
GROUP BY project_id
ORDER BY pending_amount DESC;

-- 19. Monthly finance trend
SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS month,
       transaction_type, SUM(amount) AS total_amount
FROM finance
GROUP BY month, transaction_type
ORDER BY month;

-- 20. Employee allocation across projects
SELECT pa.project_id, COUNT(DISTINCT pa.employee_id) AS total_employees,
       ROUND(AVG(pa.allocation_percentage), 2) AS avg_allocation
FROM project_allocation pa
GROUP BY pa.project_id
ORDER BY total_employees DESC;

-- 21. Over-allocated employees (total allocation above 100%)
SELECT employee_id, SUM(allocation_percentage) AS total_allocation,
       COUNT(project_id) AS total_projects
FROM project_allocation
GROUP BY employee_id
HAVING SUM(allocation_percentage) > 100
ORDER BY total_allocation DESC;