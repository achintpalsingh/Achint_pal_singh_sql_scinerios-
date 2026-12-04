-- S1: New hires of 2025.
-- Not written yet. The output contract is in docs/user-stories.md.


-- ## S1 — New hires of 2025 (25 points)

-- HR is preparing the annual onboarding review and wants everyone who joined as
-- permanent staff during 2025.

-- Write the report in `db/queries/new_hires_2025.sql`.

-- **Acceptance criteria**

-- - One row per employee whose `hire_date` falls in calendar year 2025 and who is
--   permanent staff (see `docs/domain.md`).
-- - People who joined in 2025 and have since left are still new hires of 2025.
-- - Output columns, in this order: `employee_id`, `first_name`, `last_name`,
--   `hire_date`, `employment_type`.
-- - Ordered by `hire_date` (earliest first), then `last_name`, then `employee_id`.
SELECT  
employee_id,
first_name,
last_name, 
hire_date, employment_type
FROM employees
WHERE hire_date > '2025-01-01'
AND hire_date < '2026-01-01'
AND  employment_type = 'FULL_TIME'
-- AND termination_date IS NULL

ORDER BY hire_date ASC, last_name ASC, employee_id ASC;
