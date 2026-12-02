
-- FINAL VALIDATION: Table row counts

SELECT 'users' AS table_name, COUNT(*) AS total_rows
FROM users

UNION ALL

SELECT 'events', COUNT(*)
FROM events

UNION ALL

SELECT 'chatbot_interactions', COUNT(*)
FROM chatbot_interactions;

