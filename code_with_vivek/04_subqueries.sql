-- Part 4: Subqueries in MySQL
-- What Is a Subquery?
-- A subquery is a query written inside another query. 
-- The inner query runs first, and its result is passed to the outer query.

-- Topics To Be Covered:
-- 1: Single Row Subquery
-- 2: Multi Row Subquery
-- 3: Correlated Subquery
-- 4: IN / NOT IN
-- 5: EXISTS / NOT EXISTS

-- A subquery is a query written inside another query.
-- Rules:
-- Use JOIN when you want to combine data from multiple tables.
-- Use a Subquery when you want the result of one query to act as input to another query.

USE employer_database;

-- Q1. Find employees whose salary is greater than the average salary of the company.
-- Concept: Single Row Subquery — the inner query returns one value (AVG), so we compare with >.
SELECT * 
FROM employees;

SELECT * 
FROM employees
WHERE salary > (
    SELECT AVG(salary) AS avgSalary
    FROM employees
);

-- Q2. Find employees earning the highest salary in the company.
-- Concept: Single Row Subquery — MAX() returns exactly one value.
SELECT MAX(salary) AS highestSalary
FROM employees;

SELECT * 
FROM employees
WHERE salary = (
    SELECT MAX(salary) AS highestSalary
    FROM employees
);

-- Q3. Find employees who work in the same department as 'Aarav Sharma'.
-- Concept: Multi Row Subquery with IN — used because Aarav Sharma could theoretically belong to more than one department (e.g., if there are multiple employees with the same name).
SELECT department 
FROM employees
WHERE employee_name = 'Aarav Sharma';

SELECT * 
FROM employees
WHERE department IN (
    SELECT department 
    FROM employees
    WHERE employee_name = 'Aarav Sharma'
);

-- Q4. Find employees whose salary is greater than all employees in the Support department.
-- Concept: Multi Row Subquery with ALL — the employee's salary must be greater than every salary in the Support department.
SELECT salary
FROM employees
WHERE department = 'Support';

SELECT *
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE department = 'Support'
);

-- 05. Find employees working in departments where at least one employee is currently on leave.
-- Concept: Multi Row Subquery with IN — get the list of departments that have at least one person on leave, then find all employees in those departments.
SELECT department
FROM employees
WHERE employment_status = 'On Leave';

SELECT *
FROM employees
WHERE department IN (
    SELECT department
    FROM employees
    WHERE employment_status = 'On Leave'
);

SELECT *
FROM employees
WHERE employment_status = 'On Leave' AND department IN (
    SELECT department
    FROM employees
    WHERE employment_status = 'On Leave'
);

-- Q6. Find employees who have received bonuses.
-- Concept: Three valid approaches — choose based on what you need in your output.
SELECT DISTINCT employee_id
FROM bonuses;

SELECT *
FROM employees
WHERE employee_id IN (
    SELECT DISTINCT employee_id
    FROM bonuses
);

SELECT e.employee_name, e.salary, b.bonus_amount, b.bonus_date
FROM employees AS e
INNER JOIN bonuses as b
ON e.employee_id = b.employee_id;

SELECT e.employee_name, e.salary, b.bonus_amount, b.bonus_date
FROM employees AS e
RIGHT JOIN bonuses as b
ON e.employee_id = b.employee_id;

-- Q7. Find employees who never received any bonus.
-- Concept: Two valid approaches using exclusion logic.
SELECT * 
FROM employees;

SELECT DISTINCT employee_id
FROM bonuses;

SELECT *
FROM employees 
WHERE employee_id NOT IN (
    SELECT DISTINCT employee_id
    FROM bonuses
);

SELECT * 
FROM employees AS e 
LEFT JOIN bonuses AS b
ON e.employee_id = b.employee_id
WHERE b.bonus_id IS NULL;

-- Q8. Find employees whose salary is greater than the average salary of their own department
-- Concept: Correlated Subquery — the inner query references the outer query (e.department), so it re-executes for each row of the outer query.
SELECT *
FROM employees AS e
WHERE salary > (
    SELECT AVG(salary) AS avgSalary
    FROM employees AS e1
    WHERE e1.department = e.department
);

-- Q9. Find employees who are assigned to at least one project
-- Concept: EXISTS subquery — checks for the presence of a matching row in employee_projects.
SELECT employee_id
FROM employee_projects;

SELECT *
FROM employees
WHERE employee_id IN (
    SELECT employee_id
    FROM employee_projects
);

SELECT *
FROM employees AS e
WHERE EXISTS (
    SELECT *
    FROM employee_projects AS ep
    WHERE ep.employee_id = e.employee_id
);

-- Q10. Find employees who earn more than their manager
-- Concept: Correlated Subquery — for each employee, the subquery looks up that employee's manager's salary using e.manager_id.
SELECT *
FROM employees;

SELECT *
FROM employees AS e
WHERE salary > (
    SELECT salary
    FROM employees m 
    WHERE m.employee_id = e.manager_id
);




