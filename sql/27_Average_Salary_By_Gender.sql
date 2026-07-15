SELECT
    gender,
    ROUND(AVG(salary),2) AS average_salary
FROM employees
GROUP BY gender;