-- S2: Employee roster.
-- Not written yet. The output contract is in docs/user-stories.md.

-- """"
-- ## S2 — Employee roster (25 points)

-- The people team wants one list of everybody on file — current and former, permanent
-- and contract — with where they sit and who they report to.

-- Write the report in `db/queries/employee_roster.sql`.

-- **Acceptance criteria**

-- - Exactly one row per row in `employees`. Nobody is left out, and nobody appears twice.
-- - Output columns, in this order:
--   - `employee_id`
--   - `employee_name` — first name, a space, last name
--   - `job_title` — the title's name
--   - `department_name` — NULL for someone not assigned to a department
--   - `manager_name` — the manager's first name, a space, last name; NULL for someone
--     with no manager
-- - Ordered by `employee_id`.

-- """"
SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    j.title AS job_title,
    d.department_name,
    CONCAT(m.first_name, ' ', m.last_name) AS manager_name

FROM employees e

INNER JOIN job_titles j
    ON e.job_title_id = j.job_title_id

LEFT JOIN departments d
    ON e.department_id = d.department_id
-- mamangr_id == emply _id 
LEFT JOIN employees m
    ON e.manager_id = m.employee_id

ORDER BY e.employee_id ASC;

-- SELECT 
-- e.employee_id,
-- CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
-- e.job_title_id,
-- e.department_id,
-- e.manager_id,
-- c(j.title as job_title,
-- CONCAT( m.first_name, ' ', m.last_name) AS manager_name
-- FROM
-- employees e
-- INNER JOIN
-- job_titles j
-- -- ON 
-- ON j.job_title = e.job_title_id

-- -- LEFT JOIN 
-- LEFT JOIN employees m
--     ON e.manager_id = m.employee_id


-- order by 'employee_id' ASC;


-- `job_title` — the title's name

-- -- WHERE FALSE
-- ORDER BY 'employee_id';
