-- Headcount at Q1 close: everyone employed on 2026-03-31.
SELECT
  e.employee_id,
  e.first_name,
  e.last_name,
  e.hire_date
FROM employees AS e
WHERE e.hire_date <= '2026-03-31'
  -- Still employed on the as-of date = termination date falls after it.
  AND(
    e.termination_date IS NULL
    OR e.termination_date > '2026-03-31'
  )
ORDER BY
  e.employee_id ASC;

-- ## B1 — Headcount at Q1 close is nearly empty (20 points)

-- Filed by: HR operations

-- Report: `db/queries/headcount_as_of_q1.sql`

-- The quarter-close headcount report is supposed to list everyone who was an employee
-- on 2026-03-31. We have roughly two dozen people on staff. The report lists two.

-- Looking at who it does list: both are people who have handed in their notice and are
-- leaving later this year. Nobody else appears — not the chief executive, not anyone who
-- joined this quarter.

-- **Expected**

-- - Everyone who was an employee on 2026-03-31 is listed: hired on or before that day,
--   and not yet gone on that day (see `termination_date` in `docs/domain.md`).
-- - People who left before that day, or whose first day of no longer being an employee
--   *is* that day, are not listed.
-- - People hired after that day are not listed.
-- - The columns and their order do not change; rows stay ordered by `employee_id`.
