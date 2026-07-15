SELECT
CASE
    WHEN salary < 60000 THEN 'Below 60K'
    WHEN salary BETWEEN 60000 AND 79999 THEN '60K-79K'
    WHEN salary BETWEEN 80000 AND 99999 THEN '80K-99K'
    ELSE '100K+'
END AS salary_range,
COUNT(*) AS employees
FROM employees
GROUP BY salary_range
ORDER BY employees DESC;