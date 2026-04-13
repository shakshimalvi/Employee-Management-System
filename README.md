# Employee-Management-System

A complete **SQL-based Employee Management and Payroll System** built for efficient HR operations, payroll processing, leave management, and insightful business analytics.

### 📋 Project Overview

This project demonstrates a relational database design for managing employees, departments, salaries, qualifications, leaves, and payroll. It includes well-structured tables with proper relationships and a rich set of analytical SQL queries for generating key HR insights.

### 🗄️ Database Schema

**Tables Created:**

- **JobDepartment** — Stores job roles, departments, and salary ranges
- **SalaryBonus** — Manages salary, annual pay, and bonuses
- **Employee** — Core employee information (personal + job details)
- **Qualification** — Employee qualifications and positions
- **Leaves** — Leave records with reasons
- **Payroll** — Monthly payroll processing with deductions and reports

**Key Relationships:**
- One-to-Many relationships between departments, employees, salary, leaves, and payroll
- Proper foreign key constraints with `ON DELETE` and `ON UPDATE` handling

### ✨ Features & Analysis Included

#### 1. Employee Insights
- Total employee count
- Department-wise employee distribution
- Top 5 highest-paid employees
- Total salary expenditure

#### 2. Job Role & Department Analysis
- Number of job roles per department
- Average salary per department
- Highest paying job roles
- Department-wise salary allocation

#### 3. Qualification & Skills
- Employees with highest qualifications
- Positions requiring most qualifications

#### 4. Leave & Absence Patterns
- Leave trends by year
- Average leaves per employee by department
- Employees with maximum leaves
- Impact of leaves on payroll

#### 5. Payroll & Compensation Analysis
- Monthly payroll summary
- Bonus distribution by department
- Total earnings (Salary + Bonus)
- Leave deduction impact on payroll

### 🛠️ Technologies Used

- **MySQL** / **PostgreSQL** compatible
- SQL DDL (Data Definition Language)
- SQL DML & Analytical Queries
- Foreign Keys & Constraints
- Aggregate Functions, Joins, GROUP BY, Window Functions

<img width="1333" height="882" alt="Screenshot 2026-02-20 183207" src="https://github.com/user-attachments/assets/aabc2234-5646-4b5e-8fd4-391bf861c8e4" />
