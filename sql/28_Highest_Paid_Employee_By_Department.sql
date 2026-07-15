SELECT
    d.department_name,
    e.first_name,
    e.last_name,
    e.salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
WHERE (e.department_id, e.salary) IN
(
    SELECT department_id, MAX(salary)
    FROM employees
    GROUP BY department_id
)
ORDER BY e.salary DESC;