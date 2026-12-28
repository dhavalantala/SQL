-- Filtering Data in MySQL
USE employer_database;

-- Q1. Retrieve all details of all employees.
SELECT * 
FROM employees;

-- Q2. Retrieve the employee name, department, and salary of all employees.
SELECT employee_name, department, salary 
FROM employees;

-- Find all unique departments available in the company.
-- => Whenever you want to find unique values from a particular column, you have to use DISTINCT(column_name).
SELECT DISTINCT(department) 
FROM employees 
WHERE department IS NOT NULL; -- I had NULL values in the output, so I used WHERE.

-- Find all employees who belong to the IT department.
SELECT * 
FROM employees 
WHERE department = "IT";

-- Find employees earning more than 80,000.
SELECT * 
FROM employees 
WHERE salary > 80000;

-- Find employees earning less than 80,000.
SELECT * 
FROM employees 
WHERE salary < 80000;

-- Find IT employees earning more than 80,000.
SELECT * 
FROM employees 
WHERE department = "IT" AND salary > 80000;

-- Find IT employees earning less than 80,000.
SELECT * 
FROM employees 
WHERE department = "IT" AND salary < 80000;

-- Find non-IT employees earning more than 80,000.
SELECT * 
FROM employees 
WHERE department != "IT" AND salary > 80000;

-- Find non-IT employees earning less than 80,000.
SELECT * 
FROM employees 
WHERE department != "IT" AND salary < 80000;

-- Find employees who work in either IT or Finance.
SELECT * 
FROM employees 
WHERE department IN('IT', 'Finance');

SELECT * 
FROM employees 
WHERE department = 'IT' OR department = 'Finance';

-- Find employees who are not currently active.
SELECT * 
FROM employees 
WHERE employment_status != 'Active';

SELECT * 
FROM employees 
WHERE employment_status <> 'Active';

SELECT * 
FROM employees 
WHERE NOT employment_status = 'Active';

-- Find employees working in the IT, HR, or Finance departments.
SELECT * 
FROM employees 
WHERE department IN('IT', 'HR', 'Finance');

-- Find employees whose salary is between 50,000 and 80,000.
SELECT * 
FROM employees 
WHERE salary BETWEEN 50000 AND 80000;

SELECT * 
FROM employees 
WHERE salary >= 50000 AND salary <= 80000;

-- Find employees whose name starts with 'A'.
SELECT * 
FROM employees 
WHERE employee_name 
LIKE "A%";

SELECT * 
FROM employees 
WHERE employee_name 
LIKE "% V%";

-- Find employees whose email belongs to Gmail.
SELECT * 
FROM employees 
WHERE email 
LIKE "%@gmail%";

SELECT * 
FROM employees 
WHERE email 
LIKE "%@gmail.com";

-- Find active employees whose name starts with 'S'.
SELECT * 
FROM employees 
WHERE employment_status = "Active" AND employee_name 
LIKE "S%";

-- Find employees who don't have a manager assigned.
SELECT * 
FROM employees 
WHERE manager_id IS NULL;

-- Find employees whose email is available.
SELECT * 
FROM employees 
WHERE email IS NOT NULL;

-- Find employees sorted by salary from lowest to highest.
-- Use 'ORDER BY' because we don't have any conditions.
SELECT salary, employee_name 
FROM employees 
WHERE salary IS NOT NULL 
ORDER BY salary;

-- Find employees sorted by salary from highest to lowest.
-- Use 'ORDER BY' because we don't have any conditions.
SELECT salary, employee_name 
FROM employees 
WHERE salary IS NOT NULL 
ORDER BY salary DESC;

-- Sort employees by department and then by salary in descending order.
SELECT salary, employee_name, department 
FROM employees 
WHERE department IS NOT NULL 
ORDER BY department, salary DESC;

-- Find the top 5 highest-paid employees.
SELECT * 
FROM employees 
ORDER BY salary DESC 
LIMIT 5;

-- Find the top 3 highest-paid employees from the IT and Finance departments whose salary is between 70,000 and 1,00,000.
SELECT employee_name, department, salary 
FROM employees 
WHERE department IN('IT', 'Finance') AND salary BETWEEN 70000 AND 100000 
ORDER BY salary DESC LIMIT 3;

-- Update an employee_name in the employees table where employee_id is 2.
UPDATE employees -- Select the table you want to update.
SET employee_name = "Dhaval Antala" -- Specify what you want to update using SET.
WHERE employee_id = 2; -- Specify where you want to update.

-- Same as DELETE:
DELETE FROM employees 
WHERE manager_id = 2; -- Delete employees where manager_id is 2 in the employees table.