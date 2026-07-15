SELECT
    status,
    COUNT(*) AS total
FROM attendance
GROUP BY status
ORDER BY total DESC;