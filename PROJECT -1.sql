CREATE DATABASE employeedb8;
USE employeedb8;
-- Table 1: Job Department
CREATE TABLE JobDepartment (
    Job_ID INT PRIMARY KEY,
    jobdept VARCHAR(50),
    name VARCHAR(100),
    description TEXT,
    salaryrange VARCHAR(50)
);
SELECT * FROM jobdepartment;
-- Table 2: Salary/Bonus
CREATE TABLE SalaryBonus (
    salary_ID INT PRIMARY KEY,
    Job_ID INT,
    amount DECIMAL(10,2),
    annual DECIMAL(10,2),
    bonus DECIMAL(10,2),
    FOREIGN KEY (job_ID) REFERENCES JobDepartment(Job_ID)
  );      

SELECT * FROM Salarybonus;
-- Table 3: Employee
CREATE TABLE Employee (
    emp_ID INT PRIMARY KEY,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    contact_add VARCHAR(100),
    emp_email VARCHAR(100) UNIQUE,
    emp_pass VARCHAR(50),
    Job_ID INT,
     FOREIGN KEY (Job_ID) REFERENCES JobDepartment(Job_ID)
        
);

SELECT * FROM Employee;
-- Table 4: Qualification
CREATE TABLE Qualification (
    QualID INT PRIMARY KEY,
    Emp_ID INT,
    Position VARCHAR(50),
    Requirements VARCHAR(255),
    Date_In DATE,
     FOREIGN KEY (Emp_ID) REFERENCES Employee(emp_ID)
        
);
SELECT * FROM Qualification;
-- Table 5: Leaves
CREATE TABLE Leaves (
    leave_ID INT PRIMARY KEY,
    emp_ID INT,
    date DATE,
    reason TEXT,
   FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID)
     );   
SELECT * FROM  leaves;
-- Table 6: Payroll
CREATE TABLE Payroll (
    payroll_ID INT PRIMARY KEY,
    emp_ID INT,
    job_ID INT,
    salary_ID INT,
    leave_ID INT,
    date DATE,
    report TEXT,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID),
    FOREIGN KEY (job_ID) REFERENCES JobDepartment(Job_ID),
    FOREIGN KEY (salary_ID) REFERENCES SalaryBonus(salary_ID),
    FOREIGN KEY (leave_ID) REFERENCES Leaves(leave_ID)
);
SELECT * FROM Payroll;
--  1. EMPLOYEE INSIGHTS
-- How many unique employees are currently in the system?
SELECT COUNT(DISTINCT emp_ID) AS total_employees
FROM employee;
-- Departments with highest employees
SELECT jd.jobdept, COUNT(e.emp_ID) AS employee_count
FROM Employee e
JOIN JobDepartment jd ON e.Job_ID = jd.Job_ID
GROUP BY jd.jobdept
ORDER BY employee_count DESC;
-- What is the average salary per department
SELECT jd.jobdept, AVG(sb.amount) AS avg_salary
FROM SalaryBonus sb
JOIN JobDepartment jd ON sb.Job_ID = jd.Job_ID
GROUP BY jd.jobdept;
-- Who are the top 5 highest-paid employees
SELECT e.firstname, e.lastname, sb.amount
FROM Employee e
JOIN SalaryBonus sb ON e.Job_ID = sb.Job_ID
ORDER BY sb.amount DESC
LIMIT 5;
-- What is the total salary expenditure across the company
SELECT SUM(amount) AS total_salary_expenditure
FROM SalaryBonus;
-- 2.JOB ROLE AND DEPARTMENT ANALYSIS
-- How many different job roles exist in each department?
SELECT jobdept, COUNT(DISTINCT name) AS job_roles
FROM JobDepartment
GROUP BY jobdept;
-- What is the average salary range per department
SELECT jd.jobdept, AVG(sb.amount) AS avg_salary
FROM JobDepartment jd
JOIN SalaryBonus sb ON jd.Job_ID = sb.Job_ID
GROUP BY jd.jobdept;
-- Which job roles offer the highest salary
SELECT jd.name, sb.amount
FROM SalaryBonus sb
JOIN JobDepartment jd ON sb.Job_ID = jd.Job_ID
ORDER BY sb.amount DESC;
-- Which departments have the highest total salary allocation
SELECT jd.jobdept, SUM(sb.amount) AS total_salary
FROM JobDepartment jd
JOIN SalaryBonus sb ON jd.Job_ID = sb.Job_ID
GROUP BY jd.jobdept
ORDER BY total_salary DESC;

-- 3. QUALIFICATION AND SKILLS ANALYSIS
-- How many employees have at least one qualification listed?
SELECT COUNT(DISTINCT Emp_ID) AS qualified_employees
FROM Qualification;

-- Which positions require the most qualifications?
SELECT Position, COUNT(*) AS qualification_count
FROM Qualification
GROUP BY Position
ORDER BY qualification_count DESC;
-- Which employees have the highest number of qualifications?

SELECT e.firstname, e.lastname, COUNT(q.QualID) AS total_qualifications
FROM Employee e
JOIN Qualification q ON e.emp_ID = q.Emp_ID
GROUP BY e.emp_ID
ORDER BY total_qualifications DESC;
--  4.LEAVE AND ABSENCE PATTERNS
-- Which year had the most employees taking leaves
SELECT YEAR(date) AS year, COUNT(*) AS leave_count
FROM Leaves
GROUP BY YEAR(date)
ORDER BY leave_count DESC;
-- What is the average number of leave days taken by its employees per department
SELECT jd.jobdept, AVG(l.leave_ID) AS avg_leaves
FROM Leaves l
JOIN Employee e ON l.emp_ID = e.emp_ID
JOIN JobDepartment jd ON e.Job_ID = jd.Job_ID
GROUP BY jd.jobdept;
-- Which employees have taken the most leaves
SELECT e.firstname, e.lastname, COUNT(l.leave_ID) AS total_leaves
FROM Employee e
JOIN Leaves l ON e.emp_ID = l.emp_ID
GROUP BY e.emp_ID
ORDER BY total_leaves DESC;
-- What is the total number of leave days taken company-wide
SELECT COUNT(*) AS total_leave_days
FROM Leaves;
-- How do leave days correlate with payroll amounts
SELECT e.emp_ID, COUNT(l.leave_ID) AS leaves_taken, SUM(p.total_amount) AS payroll
FROM Employee e
JOIN Leaves l ON e.emp_ID = l.emp_ID
JOIN Payroll p ON e.emp_ID = p.emp_ID
GROUP BY e.emp_ID;
-- 5. PAYROLL AND COMPENSATION ANALYSIS
-- What is the total monthly payroll processed?
SELECT MONTH(date) AS month, SUM(total_amount) AS total_payroll
FROM Payroll
GROUP BY MONTH(date);
-- What is the average bonus given per department?
SELECT jd.jobdept, AVG(sb.bonus) AS avg_bonus
FROM SalaryBonus sb
JOIN JobDepartment jd ON sb.Job_ID = jd.Job_ID
GROUP BY jd.jobdept;
-- Which department receives the highest total bonuses
SELECT jd.jobdept, SUM(sb.bonus) AS total_bonus
FROM SalaryBonus sb
JOIN JobDepartment jd ON sb.Job_ID = jd.Job_ID
GROUP BY jd.jobdept
ORDER BY total_bonus DESC;
-- What is the average value of total_amount after considering leave deductions
SELECT AVG(total_amount) AS avg_payroll
FROM Payroll;












