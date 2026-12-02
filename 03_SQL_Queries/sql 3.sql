
-- QUERY 3: Chatbot starters and percentage of registered users

WITH registered_users AS (
    SELECT COUNT(DISTINCT user_id) AS total_users
    FROM users
),
chatbot_starters AS (
    SELECT COUNT(DISTINCT user_id) AS chatbot_users
    FROM chatbot_interactions
)
SELECT
    r.total_users,
    c.chatbot_users,
    ROUND(
        100.0 * c.chatbot_users / NULLIF(r.total_users, 0),
        2
    ) AS chatbot_starter_percentage
FROM registered_users r
CROSS JOIN chatbot_starters c;
