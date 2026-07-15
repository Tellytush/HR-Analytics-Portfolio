SELECT
    gender,
    COUNT(*) AS total_employees
FROM employees
GROUP BY gender
ORDER BY total_employees DESC;