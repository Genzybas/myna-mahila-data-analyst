
-- QUERY 4: Monthly Active Users (MAU)

SELECT
    STRFTIME('%Y-%m', event_timestamp) AS activity_month,
    COUNT(DISTINCT user_id) AS monthly_active_users
FROM events
WHERE
    event_timestamp IS NOT NULL
    AND TRIM(event_timestamp) <> ''
    AND user_id IN (
        SELECT user_id
        FROM users
    )
GROUP BY STRFTIME('%Y-%m', event_timestamp)
ORDER BY activity_month;
