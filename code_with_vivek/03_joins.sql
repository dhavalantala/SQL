-- Joins in MySQL
-- A JOIN combines data from two or more tables based on a related column.

-- INNER JOIN: return only the rows that match in both tables.

-- LEFT JOIN: return all rows from the left table, plus matching rows from the right.

-- WHERE and HAVING both work here in MySQL, but WHERE is the correct choice.

USE employer_database;

-- Q1. Display employee name, bonus amount, and bonus date.
-- Only write common values between TABLE e and TABLE b  
SELECT e.employee_name, b.bonus_amount, b.bonus_date
FROM employees AS e
INNER JOIN bonuses AS b
ON e.employee_id = b.employee_id;

-- Write it everything thats avaible on left side TABLE 
SELECT e.employee_name, b.bonus_amount, b.bonus_date
FROM employees AS e
LEFT JOIN bonuses AS b
ON e.employee_id = b.employee_id;

-- Q2. Display employee name, project name, and role in the project.
SELECT e.employee_name, ep.role, p.project_name
FROM employees AS e
INNER JOIN employee_projects AS ep
ON e.employee_id = ep.employee_id
INNER JOIN projects AS p
ON ep.project_id = p.project_id;

-- Q3. Display employees who received a bonus greater than 10,000.
SELECT e.employee_name, b.bonus_amount
FROM employees AS e
INNER JOIN bonuses AS b
ON e.employee_id = b.employee_id
WHERE b.bonus_amount > 10000;
-- HAVING b.bonus_amount > 10000;
-- here having and where both are work very well

-- Q4. Display employees who are currently on leave along with their manager names.
SELECT e.employee_name AS employeeName, m.employee_name AS managerName
FROM employees AS e
LEFT JOIN employees AS m
ON e.manager_id = m.employee_id
WHERE e.employment_status = 'On Leave';

-- Q5. Find employees who never received any bonus.
SELECT e.employee_name AS employee_name, b.bonus_amount AS bonus_amount
FROM employees AS e
LEFT JOIN bonuses AS b
ON e.employee_id = b.employee_id
WHERE b.bonus_id IS NULL;

-- Q6. Display all managers along with the employees they manage, including managers who manage no employees.
SELECT m.employee_name AS managerName, e.employee_name AS employeeName
FROM employees AS m
LEFT JOIN employees AS e
ON m.employee_id = e.manager_id
WHERE m.employee_id IN (
    SELECT DISTINCT employee_id
    FROM employees
    WHERE manager_id IS NULL
);

-- Q7. Find employees working on more than one project.
SELECT e.employee_id AS employeeID, e.employee_name AS employeeName, COUNT(p.project_id) AS totalProject 
FROM employees AS e
INNER JOIN employee_projects AS p
ON e.employee_id = p.employee_id
GROUP BY e.employee_id
HAVING COUNT(p.project_id) >= 2;

-- Q8. Find employees who are not assigned to any project.
SELECT e.employee_id AS employeeID, e.employee_name AS employeeName, ep.project_id AS projectID
FROM employees AS e
LEFT JOIN employee_projects AS ep
ON e.employee_id = ep.employee_id
WHERE ep.project_id IS NULL;

-- Q9. Find projects that currently have no employees assigned.
SELECT p.project_name, ep.employee_id
FROM projects as p
LEFT JOIN employee_projects as ep
ON p.project_id = ep.project_id
WHERE ep.employee_id IS NULL;

-- Q10. Display client names along with the total number of orders placed.
SELECT c.client_name AS clientName, COUNT(od.client_id) AS totalOrder
FROM clients AS c
LEFT JOIN orders_data AS od
ON c.client_id = od.client_id
GROUP BY c.client_name;

-- Q11. Display each client's projects and their budgets.
SELECT c.client_name AS clientName, p.project_name AS projectName, p.project_budget AS projectBudget
FROM clients as c
INNER JOIN projects as p
ON c.client_id = p.client_id;