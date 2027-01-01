-- A Window Function performs calculations across a set of rows without collapsing the result into a single row.

-- Topic to be covered:
-- OVER ()  → Defines the set of rows on which a window function performs calculations.
-- PARTITION BY → Divides rows into groups so the window tunction can operate separately on each group
-- ROW_NUMBER ()    → Assigns a unique sequential number to each row.
-- RANK () → Assigns ranks to rows, leaving gaps when duplicate values exist.
-- DENSE_RANK() → Assigns ranks to rows without leaving gaps for duplicate values.
-- LAG () → Returns the value from the previous row.
-- LEAD () → Returns the value from the next row.

USE employer_database;

-- Q1. Assign a unique row number to each employee based on salary.
SELECT *,
ROW_NUMBER() OVER(ORDER BY salary DESC) AS number_by_salary
FROM employees;

-- Q2. Rank employees based on salary.
SELECT *,
RANK() OVER(ORDER BY salary DESC) AS rank_by_salary
FROM employees;

-- Q3. Rank employees based on salary using DENSE_RANK().
SELECT *,
DENSE_RANK() OVER(ORDER BY salary DESC) AS rank_by_salary
FROM employees;

-- Q4: ROW_NUMBER VS RANK VS DENSE_RANK
SELECT employee_name, salary,
    ROW_NUMBER() OVER(ORDER BY salary DESC) AS row_number_ranking,
    RANK()       OVER(ORDER BY salary DESC) AS rank_ranking,
    DENSE_RANK() OVER(ORDER BY salary DESC) AS dense_rank_ranking
FROM employees;

-- Q5. Find the employee having the 10th highest salary.
-- Method:- 1
SELECT *
FROM (
    SELECT *,
    DENSE_RANK() OVER(ORDER BY salary DESC) AS ranking_by_salary
    FROM employees) T
WHERE ranking_by_salary = 10;

-- Method:- 2
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;

-- Q6. Display employee rank within each department based on salary.
-- WITH RANK()
SELECT employee_name, department, salary,
RANK() OVER(PARTITION BY department ORDER BY salary DESC) 
FROM employees
WHERE department IS NOT NULL;

-- WITH DENSE_RANK()
SELECT employee_name, department, salary,
DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) 
FROM employees
WHERE department IS NOT NULL;

-- Q7. Find the highest-paid employee from each department
SELECT *
FROM(
    SELECT employee_name, department, salary,
    DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS rank_by_salary
    FROM employees
    WHERE department IS NOT NULL
) t
WHERE rank_by_salary = 1; 

-- Method:- 2 More Readable and Clear
WITH ranked AS(
    SELECT employee_name, department, salary,
    DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS rank_by_salary
    FROM employees
    WHERE department IS NOT NULL
)
SELECT *
FROM ranked
WHERE rank_by_salary = 1;

-- Q8. Find employees earning more than the previous employee
SELECT *
FROM(
    SELECT *,
    LAG(salary, 1) OVER(ORDER BY employee_id) AS previous_salary
    FROM employees
    ) T
WHERE salary > previous_salary;

-- Q9. Find employees earning less than the next employee
SELECT *
FROM(
    SELECT *,
    LEAD(salary, 1) OVER(ORDER BY employee_id) AS next_salary
    FROM employees
    ) T
WHERE salary < next_salary;

-- Q10. Display the salary difference between each employee and the previous employee
SELECT *,
salary - LAG(salary) OVER(ORDER BY employee_id) AS salary_difference
FROM employees;

-- Q11. LAG vs LEAD — side-by-side comparison
SELECT *,
    LAG(salary, 1, 0)  OVER(ORDER BY employee_id) AS previous_salary,
    LEAD(salary) OVER(ORDER BY employee_id) AS next_salary
FROM employees;

-- Q12. GROUP BY vs PARTITION BY — side-by-side comparison
-- GROUP BY: collapses all rows — result has one row per department
SELECT department
FROM employees
GROUP BY department;

-- PARTITION BY: keeps all rows — every employee appears with their dept rank
SELECT *,
    RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS ranking
FROM employees;

-- Q13. Find departments where multiple employees share the same salary rank
WITH ranked AS(
    SELECT *,
    RANK() OVER(PARTITION BY department ORDER BY salary) AS salary_rank
    FROM employees
    WHERE department IS NOT NULL
)
SELECT department, salary_rank, COUNT(*) AS total_employee
FROM ranked
GROUP BY department, salary_rank
HAVING COUNT(*) >1;

-- Q14. Display each employee along with the total salary expense of their department
-- This gives us total_salary_exxpense with employees.
SELECT *,
SUM(salary) OVER(PARTITION BY department ) AS total_salary_exxpense
FROM employees;

-- This gives us only department with total_salary_exxpense.
SELECT department, SUM(salary) AS total_salary_exxpense
FROM employees
GROUP BY department;

-- Q15. Display a running total (cumulative sum) of salaries within each department.
SELECT *,
SUM(salary) OVER(PARTITION BY department ORDER BY employee_id) AS running_total
FROM employees
WHERE department IS NOT NULL;

-- Q16. Find employees earning more than the average salary of their department
WITH avg_table AS(SELECT *,
AVG(salary) OVER(PARTITION BY department) AS avg_salary
FROM employees
WHERE department IS NOT NULL)
SELECT *
FROM avg_table
WHERE salary > avg_salary; 

-- Window Functions Cheatsheet
-- ROW_NUMBER: unique sequential number (no ties)
-- ROW_NUMBER() OVER(ORDER BY salary DESC);

-- RANK: same rank for ties, gaps after ties
-- RANK() OVER(ORDER BY salary DESC);

-- DENSE_RANK: same rank for ties, NO gaps
-- DENSE_RANK() OVER(ORDER BY salary DESC);

-- LAG: value from the PREVIOUS row
-- LAG(salary) OVER(ORDER BY employee_id);

-- LEAD: value from the NEXT row
-- LEAD(salary) OVER(ORDER BY employee_id);

-- SUM as running total (ORDER BY creates cumulative)
-- SUM(salary) OVER(PARTITION BY department ORDER BY employee_id);

-- SUM as partition total (no ORDER BY = full group total)
-- SUM(salary) OVER(PARTITION BY department);

-- AVG per partition (group average on every row)
-- AVG(salary) OVER(PARTITION BY department);


-- Quick Decision Guide
-- Need unique row labels?                  → ROW_NUMBER()
-- Need ranks with gaps for ties?           → RANK()
-- Need ranks without gaps for ties?        → DENSE_RANK()
-- Need Nth highest/lowest value?           → DENSE_RANK() + WHERE ranking = N
-- Need previous row's value?               → LAG()
-- Need next row's value?                   → LEAD()
-- Need running total?                      → SUM() OVER(ORDER BY ...)
-- Need group total per row?                → SUM() OVER(PARTITION BY ...)
-- Need group avg per row?                  → AVG() OVER(PARTITION BY ...)
-- Need rank within a group?                → RANK/DENSE_RANK() OVER(PARTITION BY ...)

