SELECT
CASE
    WHEN AGE(CURRENT_DATE, hire_date) < INTERVAL '2 years' THEN '0-2 Years'
    WHEN AGE(CURRENT_DATE, hire_date) < INTERVAL '5 years' THEN '2-5 Years'
    ELSE '5+ Years'
END AS tenure_group,
COUNT(*) AS employees
FROM employees
GROUP BY tenure_group
ORDER BY employees DESC;