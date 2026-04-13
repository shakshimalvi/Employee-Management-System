-- Creating Database
CREATE DATABASE project_db;

-- Using Database 
use project_db;

-- Table 1: Job Department
CREATE TABLE JobDepartment (
    Job_ID INT PRIMARY KEY,
    jobdept VARCHAR(50),
    name VARCHAR(100),
    description TEXT,
    salaryrange VARCHAR(50)
);

-- Display Data from Job Department table
select * from JobDepartment;


-- Table 2: Salary/Bonus
CREATE TABLE SalaryBonus (
    salary_ID INT PRIMARY KEY,
    Job_ID INT,
    amount DECIMAL(10,2),
    annual DECIMAL(10,2),
    bonus DECIMAL(10,2),
    CONSTRAINT fk_salary_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(Job_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

 -- Display Data from Salary bonus table
select * from SalaryBonus;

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
    CONSTRAINT fk_employee_job FOREIGN KEY (Job_ID)
        REFERENCES JobDepartment(Job_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);
 -- Display Data from Employee table
 select * from Employee;
 
 -- Table 4: Qualification
CREATE TABLE Qualification (
    QualID INT PRIMARY KEY,
    Emp_ID INT,
    Position VARCHAR(50),
    Requirements VARCHAR(255),
    Date_In DATE,
    CONSTRAINT fk_qualification_emp FOREIGN KEY (Emp_ID)
        REFERENCES Employee(emp_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
 -- Display Data from  Qualification table
 select * from Qualification;
 
 -- Table 5: Leaves
CREATE TABLE Leaves (
    leave_ID INT PRIMARY KEY,
    emp_ID INT,
    date DATE,
    reason TEXT,
    CONSTRAINT fk_leave_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);
-- Display Data from  Leaves table
 select * from Leaves;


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
    CONSTRAINT fk_payroll_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(job_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_salary FOREIGN KEY (salary_ID) REFERENCES SalaryBonus(salary_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_leave FOREIGN KEY (leave_ID) REFERENCES Leaves(leave_ID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- Display Data from  Payroll table
select * from payroll;

-- Analysis Questions

-- 1. EMPLOYEE INSIGHTS

select * from Employee;

-- How many unique employees are currently in the system?
SELECT COUNT(emp_ID) FROM Employee;

-- Which departments have the highest number of employees?
select j.jobdept,count(e.emp_ID) as Total_Count from employee as e
join JobDepartment as j
on e.Job_ID=j.Job_ID
group by j.jobdept
order by Total_Count desc
limit 1;

-- What is the average salary per department?
select j.jobdept,avg(s.amount) as Average_Salary from SalaryBonus as s
join JobDepartment as j
on s.Job_ID=j.Job_ID
group by j.jobdept;


select * from SalaryBonus;
select * from Employee;


-- Who are the top 5 highest-paid employees?
SELECT e.emp_ID, e.firstname, e.lastname, s.amount AS salary
FROM Employee e JOIN SalaryBonus s 
ON e.Job_ID = s.Job_ID ORDER BY s.amount DESC
 LIMIT 5;

-- What is the total salary expenditure across the company?
SELECT SUM(amount) AS total_salary_expenditure
FROM SalaryBonus;

-- 2. JOB ROLE AND DEPARTMENT ANALYSIS

-- How many different job roles exist in each department?
select jobdept,count(DISTINCT name) as "Number of Job Role" from JobDepartment
group by jobdept;

-- What is the average salary range per department?
SELECT jd.jobdept,AVG(sb.annual) AS avg_annual_salary
FROM SalaryBonus as sb
JOIN JobDepartment as jd
ON sb.Job_ID = jd.Job_ID
GROUP BY jd.jobdept;

-- Which job roles offer the highest salary?
SELECT jd.name, jd.jobdept, sb.amount FROM JobDepartment as jd 
JOIN SalaryBonus as sb 
ON jd.Job_ID = sb.Job_ID 
ORDER BY sb.amount DESC
 LIMIT 3;

-- Which departments have the highest total salary allocation?
SELECT jd.jobdept,sum(sb.amount) AS "Highest Salary"
FROM SalaryBonus as sb
JOIN JobDepartment as jd
ON sb.Job_ID = jd.Job_ID
GROUP BY jd.jobdept
order by sum(sb.amount) desc
limit 1;

-- 3. QUALIFICATION AND SKILLS ANALYSIS
select * from Employee;
select * from Qualification;

-- How many employees have at least one qualification listed?
-- Better top paid employees
SELECT e.emp_ID, CONCAT(e.firstname, ' ', e.lastname) AS name, jd.name AS job_title, sb.amount
FROM Employee e
JOIN JobDepartment jd ON e.Job_ID = jd.Job_ID
JOIN SalaryBonus sb ON jd.Job_ID = sb.Job_ID
ORDER BY sb.amount 
DESC LIMIT 5;

-- Which positions require the most qualifications?
SELECT q.Position,COUNT(q.QualID) AS number_of_qualifications,COUNT(DISTINCT q.Emp_ID) AS number_of_employees_in_this_position
FROM Qualification q
GROUP BY q.Position
ORDER BY number_of_qualifications DESC
LIMIT 5;

-- Which employees have the highest number of qualifications
SELECT 
    e.emp_ID,
    CONCAT(e.firstname, ' ', e.lastname) AS full_name,
    e.emp_email,
    COUNT(q.QualID) AS qualification_count
FROM Employee e
LEFT JOIN Qualification q ON e.emp_ID = q.Emp_ID
GROUP BY e.emp_ID, e.firstname, e.lastname, e.emp_email
HAVING qualification_count > 0  
ORDER BY qualification_count DESC
LIMIT 1;

-- 4. LEAVE AND ABSENCE PATTERNS

-- Which year had the most employees taking leaves?
SELECT YEAR(date) AS leave_year,COUNT(*) AS number_of_leaves
FROM Leaves
GROUP BY YEAR(date)
ORDER BY number_of_leaves DESC;

-- What is the average number of leave days taken by its employees per department?
SELECT 
    jd.jobdept AS Department,
    COUNT(DISTINCT e.emp_ID) AS num_employees,ROUND(COUNT(l.leave_ID) / COUNT(DISTINCT e.emp_ID), 2) AS avg_leave_days_per_employee
FROM JobDepartment jd
LEFT JOIN Employee e ON jd.Job_ID = e.Job_ID
LEFT JOIN Leaves l ON e.emp_ID = l.emp_ID
GROUP BY jd.jobdept
ORDER BY avg_leave_days_per_employee DESC, jd.jobdept;

-- Which employees have taken the most leaves?
SELECT 
    e.emp_ID,
    e.firstname,
    e.lastname,
    e.gender,
    e.age,
    COUNT(l.leave_ID) AS leave_count
FROM Employee as e
LEFT JOIN Leaves l ON e.emp_ID = l.emp_ID
GROUP BY e.emp_ID, e.firstname, e.lastname, e.gender, e.age
ORDER BY leave_count DESC, e.emp_ID
LIMIT 1;

-- What is the total number of leave days taken company-wide?
SELECT 
    COUNT(*) AS total_leave_days_company_wide
FROM Leaves;

-- How do leave days correlate with payroll amounts?
SELECT 
    e.emp_ID,
    e.firstname,
    e.lastname,
    COUNT(l.leave_ID) AS leave_count,
    AVG(p.total_amount) AS avg_payroll_amount,
    MIN(p.total_amount) AS min_pay,
    MAX(p.total_amount) AS max_pay
FROM Employee e
LEFT JOIN Leaves l ON e.emp_ID = l.emp_ID
LEFT JOIN Payroll p ON e.emp_ID = p.emp_ID
GROUP BY e.emp_ID
HAVING leave_count > 0
ORDER BY leave_count DESC;


-- 5. PAYROLL AND COMPENSATION ANALYSIS

select * from payroll;

-- What is the total monthly payroll processed?
SELECT monthname(date) AS Month,sum(total_amount) AS "Total_Monthly_Payroll"
FROM payroll
GROUP BY monthname(date);

-- What is the average bonus given per department?
select jd.jobdept,avg(s.bonus) from SalaryBonus as s
join JobDepartment as jd
on jd.Job_Id=s.Job_Id 
group by jd.jobdept;

-- Which department receives the highest total bonuses?
select jd.jobdept,sum(s.bonus)  as "Total_Bonus" from SalaryBonus as s
join JobDepartment as jd
on jd.Job_Id=s.Job_Id 
group by jd.jobdept
order by Total_Bonus desc
limit 1;

-- What is the average value of total_amount after considering leave deductions?
SELECT ROUND(AVG(total_amount), 2) AS average_total_amount_after_deductions
FROM Payroll;


-- Key Question (Insights Based)

-- Which department contributes the most to overall payroll growth
SELECT jd.name,
       SUM(p.total_amount) AS total_payroll
FROM Payroll p
JOIN JobDepartment jd
     ON p.job_ID = jd.Job_ID
GROUP BY jd.name
ORDER BY total_payroll DESC
LIMIT 1;


-- What is the average salary per department?
select j.jobdept,avg(s.amount) as Average_Salary from SalaryBonus as s
join JobDepartment as j
on s.Job_ID=j.Job_ID
group by j.jobdept;

--  Highest Earning Employees (Including Bonus): 
SELECT e.emp_ID,e.firstname,e.lastname,SUM(p.total_amount + sb.bonus) AS total_earnings
FROM Employee as e
JOIN Payroll as p 
ON e.emp_ID = p.emp_ID
JOIN SalaryBonus sb 
ON p.salary_ID = sb.salary_ID
GROUP BY e.emp_ID, e.firstname, e.lastname
ORDER BY total_earnings DESC
LIMIT 5;

--  Leave Impact on Payroll Query
SELECT e.emp_ID,e.firstname,e.lastname,l.leave_ID,l.date,p.total_amount
FROM Employee as  e
JOIN Leaves as  l 
ON e.emp_ID = l.emp_ID
JOIN Payroll p 
ON e.emp_ID = p.emp_ID
ORDER BY l.date;

-- Bonus Distribution Analysis:
SELECT jd.name,sb.bonus
FROM SalaryBonus sb
JOIN JobDepartment jd 
ON sb.Job_ID = jd.Job_ID
ORDER BY sb.bonus DESC
limit 5;

