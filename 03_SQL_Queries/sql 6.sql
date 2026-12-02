
-- QUERY 6: Rank states by registered users

WITH state_counts AS (
    SELECT
        COALESCE(NULLIF(TRIM(state), ''), 'Not recorded')
            AS state,
        COUNT(DISTINCT user_id) AS registered_users
    FROM users
    GROUP BY
        COALESCE(NULLIF(TRIM(state), ''), 'Not recorded')
)

SELECT
    state,
    registered_users,
    RANK() OVER (
        ORDER BY registered_users DESC
    ) AS state_rank
FROM state_counts
ORDER BY
    state_rank,
    state;
