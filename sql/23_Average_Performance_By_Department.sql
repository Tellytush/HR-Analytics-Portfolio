SELECT
    d.department_name,
    ROUND(AVG(p.performance_score),2) AS average_score
FROM departments d
JOIN employees e
    ON d.department_id = e.department_id
JOIN performance_reviews p
    ON e.employee_id = p.employee_id
GROUP BY d.department_name
ORDER BY average_score DESC;