-- Part:- Aggregate Dunctions + GROUP BY + HAVING
USE employer_database;

-- Aggregate Functions:- We use aggregate functions when we want to perform a calculation on multiple rows andreturn a single value.
-- GROUP BY:- We use GROUP BY when we want to divide rows into groups and perform calculation on each group separately.
-- HAVING:- We use HAVING to filter groups after GROUP BY and aggregate functions have been applied. 

SELECT * 
FROM employees;

-- Find the total number of employees in the company.
SELECT COUNT(*) AS total_employees
FROM employees;

-- Find how many employees have a manager assigned.
SELECT COUNT(manager_id) AS total_manager_assigned
FROM employees;

SELECT COUNT(*) AS total_manager_assigned
FROM employees
WHERE manager_id IS NOT NULL;

-- COUNT(*)             => Count all rows, including rows where columns contain NULL
-- COUNT(1)             => Also counts all rows. 1 is just a constant value, so every row is counted.   
-- COUNT(COLUMN_NAME)   => Count only rows where the specified column is NOT NULL.   

-- Find the total salary expense of the company.   
SELECT SUM(salary) AS total_salary_expense
FROM employees;

-- Find the average salary of employees
SELECT AVG(salary) AS total_salary_avg
FROM employees;

-- Find the highest and lowest salary in the company.   
SELECT MIN(salary) AS min_salary, MAX(salary) AS max_salary
FROM employees;

-- Find the total number of employees in each department.   
SELECT department, COUNT(*) AS totaldepat_empl
FROM employees
WHERE department IS NOT NULL
GROUP BY department;

-- Find the average salary of employees in each city.   
SELECT city, AVG(salary) AS avg_by_city
FROM employees
GROUP BY city;

-- Find the total number of active employees in each city
SELECT city, COUNT(employment_status)
FROM employees
where employment_status = 'Active'
GROUP BY city;

-- Find the total number of active employees in each deparment
SELECT department, COUNT(employment_status) AS total_active_employee
FROM employees
where employment_status = 'Active'
GROUP BY department;

-- Find the total salary expense of employee working in mumbai for each deparment 
SELECT department, SUM(salary) AS total_salary_expense 
FROM employees
WHERE city = 'Mumbai'
GROUP BY department;

-- Find the department having more than 5 employees.   
SELECT department, COUNT(*) AS total_count
FROM employees
GROUP BY department
HAVING total_count > 5;

SELECT department, COUNT(*) AS total_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 5;

-- WHERE - Filtering rows before grouping.   
-- HAVING - filter groups after grouping.   

-- Find cities whose average salary is greater than 70,000.   
SELECT city, AVG(salary) AS average_salary 
FROM employees
GROUP BY city
HAVING average_salary > 70000;

SELECT city, AVG(salary) AS average_salary 
FROM employees
GROUP BY city
HAVING AVG(salary) > 70000;

-- find departments whose average salary lies between 60,000 to 80,000
SELECT department, AVG(salary)
FROM employees
GROUP BY department
HAVING AVG(salary) BETWEEN 60000 AND 80000;

-- Find department having at least 7 employeess who are currently on Active.   
SELECT department, COUNT(*) AS active_employees
FROM employees
WHERE employment_status = "Active"
GROUP BY department
HAVING COUNT(*) > 7;

-- Find duplicate Records by Email
SELECT email, COUNT(*) AS duplicate_email_count
FROM employees
GROUP BY email
HAVING COUNT(*) >1;

-- Show ID and name for every record with a duplicate email
SELECT employee_id, employee_name, email
FROM employees
WHERE email IN (
    SELECT email
    FROM employees
    GROUP BY email
    HAVING COUNT(*) > 1
)
ORDER BY email, employee_id;

-- ORDER OF EXECUTION:- 
-- FROM     :- Picks the tables and joins them to build the working set of rows.
-- WHERE    :- Filters individual rows before any grouping happens.
-- GROUP BY :- Puts rows with the same values into groups.
-- HAVING   :- Filters those groups, often using aggregates like COUNT() or SUM().
-- SELECT   :- Chooses the columns and computes expressions to return.
-- DISTINCT :- Removes duplicate rows from the result.
-- ORDER BY :- Sorts the result in ascending or descending order.
-- LIMIT    :- Restricts how many rows are returned.