# IT Company Analytics

SQL and Power BI analysis of IT company operations covering employees, attendance, performance, projects, clients, and finance. Data cleaned using Excel and Python.

## Project Overview
This project analyzes HR, project delivery and financial data to understand workforce productivity, absenteeism, project delays, client contribution and pending payments.

## Tools Used
 Microsoft Excel, Python, Pandas, MySQL, SQL, Matplotlib, Power BI, DAX

## Database Tables
- employees
- department
- attendance
- performance
- project
- project_allocation
- client
- finance

## What I Did
- Imported 8 tables into MySQL and corrected data types and primary keys
- Checked null values and duplicates in all tables
- Wrote SQL queries using JOIN, GROUP BY, HAVING, CASE, CTE and RANK() window function
- Analyzed salary, attendance, absenteeism and employee performance
- Analyzed project delays, client budget, pending payments and employee allocation
- Built a Power BI dashboard with KPIs, DAX measures and charts

## Key Analysis
- Average salary and top earner by department
- Salary trend by years of experience
- Absentee percentage and overtime by department
- Top performers and employees with high pending tasks
- Performance rating and productivity category distribution
- Project status, priority and delayed projects
- Total project budget by client and industry
- Revenue, pending payments and monthly finance trend
- Employee allocation and over-allocated employees

## SQL Files
- `IT Company Database Setup and Cleaning.sql` - Data type correction, null checks and duplicate checks
- `IT Company Analysis.sql` - Business analysis queries using JOIN, GROUP BY, CASE, CTE and Window Functions

## Dashboard
![IT Company Dashboard](IT_Company_Management_Dashboard.png)

## Key Insights
- Salary and absenteeism vary significantly across departments
- Attendance status is linked with employee productivity
- Delayed projects and pending payments need regular monitoring
- A few clients contribute a major share of total project budget
- Some employees are allocated to multiple projects above 100%
