
-- QUERY 5: User-level activity summary

WITH event_summary AS (
    SELECT
        user_id,
        COUNT(*) AS event_count,
        MAX(event_timestamp) AS latest_event_activity
    FROM events
    WHERE
        event_timestamp IS NOT NULL
        AND TRIM(event_timestamp) <> ''
    GROUP BY user_id
),

chatbot_summary AS (
    SELECT
        user_id,
        COUNT(*) AS chatbot_interaction_count,
        MAX(interaction_timestamp) AS latest_chatbot_activity
    FROM chatbot_interactions
    WHERE
        interaction_timestamp IS NOT NULL
        AND TRIM(interaction_timestamp) <> ''
    GROUP BY user_id
)

SELECT
    u.user_id,
    u.signup_date,
    COALESCE(e.event_count, 0) AS event_count,
    COALESCE(c.chatbot_interaction_count, 0)
        AS chatbot_interaction_count,

    CASE
        WHEN e.latest_event_activity IS NULL
            THEN c.latest_chatbot_activity
        WHEN c.latest_chatbot_activity IS NULL
            THEN e.latest_event_activity
        WHEN e.latest_event_activity >= c.latest_chatbot_activity
            THEN e.latest_event_activity
        ELSE c.latest_chatbot_activity
    END AS latest_activity

FROM users u

LEFT JOIN event_summary e
    ON u.user_id = e.user_id

LEFT JOIN chatbot_summary c
    ON u.user_id = c.user_id

ORDER BY u.user_id;
