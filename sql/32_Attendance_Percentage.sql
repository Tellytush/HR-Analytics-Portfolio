SELECT
    status,
    COUNT(*) AS total,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM attendance),2) AS percentage
FROM attendance
GROUP BY status
ORDER BY percentage DESC;