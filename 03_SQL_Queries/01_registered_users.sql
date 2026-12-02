
SELECT 'users' AS table_name, COUNT(*) AS row_count
FROM users

UNION ALL

SELECT 'events', COUNT(*)
FROM events

UNION ALL

SELECT 'chatbot_interactions', COUNT(*)
FROM chatbot_interactions;



-- QUERY 1A: Total unique registered users
SELECT
    COUNT(DISTINCT user_id) AS total_registered_users
FROM users;


-- QUERY 1B: Unique registered users by state
SELECT
    COALESCE(NULLIF(TRIM(state), ''), 'Not recorded') AS state,
    COUNT(DISTINCT user_id) AS registered_users
FROM users
GROUP BY COALESCE(NULLIF(TRIM(state), ''), 'Not recorded')
ORDER BY registered_users DESC, state ASC;
