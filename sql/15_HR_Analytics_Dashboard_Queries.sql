-- Dashboard Query 1
SELECT COUNT(*) AS total_employees
FROM employees;

-- Dashboard Query 2
SELECT ROUND(AVG(salary),2) AS average_salary
FROM employees;

-- Dashboard Query 3
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY total_employees DESC;

-- Dashboard Query 4
SELECT
    status,
    COUNT(*) AS total
FROM attendance
GROUP BY status;

-- Dashboard Query 5
SELECT
    e.first_name,
    e.last_name,
    p.performance_score
FROM employees e
JOIN performance_reviews p
ON e.employee_id = p.employee_id
ORDER BY p.performance_score DESC
LIMIT 5;

-- Dashboard Query 6
SELECT
    e.first_name,
    e.last_name,
    p.performance_score
FROM employees e
JOIN performance_reviews p
ON e.employee_id = p.employee_id
WHERE p.performance_score >= 90
ORDER BY p.performance_score DESC;