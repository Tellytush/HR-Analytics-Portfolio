SELECT
    performance_score,
    COUNT(*) AS employees
FROM performance_reviews
GROUP BY performance_score
ORDER BY performance_score DESC;