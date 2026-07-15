SELECT
    e.first_name,
    e.last_name,
    p.performance_score
FROM employees e
JOIN performance_reviews p
    ON e.employee_id = p.employee_id
ORDER BY p.performance_score DESC
LIMIT 10;