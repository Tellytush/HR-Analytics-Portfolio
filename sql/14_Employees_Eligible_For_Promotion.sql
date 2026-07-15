SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name,
    p.performance_score
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN performance_reviews p
    ON e.employee_id = p.employee_id
WHERE p.performance_score >= 90
ORDER BY p.performance_score DESC;