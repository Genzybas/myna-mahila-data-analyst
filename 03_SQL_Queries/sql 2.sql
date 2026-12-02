
-- QUERY 2: Event counts by event name and platform
SELECT
    event_name,
    platform,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS unique_users
FROM events
GROUP BY
    event_name,
    platform
ORDER BY
    total_events DESC,
    event_name ASC,
    platform ASC;
