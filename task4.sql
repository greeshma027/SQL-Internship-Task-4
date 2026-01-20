-- Sample table
-- employees(id, name, department, salary, score, created_at)

--------------------------------------------------
-- 1. ORDER BY ascending (default) and descending
--------------------------------------------------
SELECT id, name, salary
FROM employees
ORDER BY salary ASC;

SELECT id, name, salary
FROM employees
ORDER BY salary DESC;

--------------------------------------------------
-- 2. Sorting on multiple columns
--------------------------------------------------
SELECT id, name, department, salary
FROM employees
ORDER BY department ASC, salary DESC;

--------------------------------------------------
-- 3. Limit results using LIMIT
--------------------------------------------------
SELECT id, name, salary
FROM employees
ORDER BY salary DESC
LIMIT 5;

--------------------------------------------------
-- 4. Combine ORDER BY with WHERE
--------------------------------------------------
SELECT id, name, salary
FROM employees
WHERE department = 'IT'
ORDER BY salary DESC;

--------------------------------------------------
-- 5. Use OFFSET for pagination
-- Page size = 5
--------------------------------------------------
-- Page 1
SELECT id, name, salary
FROM employees
ORDER BY id
LIMIT 5 OFFSET 0;

-- Page 2
SELECT id, name, salary
FROM employees
ORDER BY id
LIMIT 5 OFFSET 5;

--------------------------------------------------
-- 6. Performance impact (index-friendly example)
-- Create index on frequently sorted columns
--------------------------------------------------
CREATE INDEX idx_employees_salary ON employees(salary);

--------------------------------------------------
-- 7. Leaderboard-style query (Top scores)
--------------------------------------------------
SELECT id, name, score
FROM employees
ORDER BY score DESC, name ASC
LIMIT 10;

--------------------------------------------------
-- 8. Edge cases
--------------------------------------------------
-- Handle NULL values in sorting
SELECT id, name, salary
FROM employees
ORDER BY salary IS NULL, salary DESC;

-- When table has fewer rows than LIMIT
SELECT id, name
FROM employees
ORDER BY created_at DESC
LIMIT 100;
