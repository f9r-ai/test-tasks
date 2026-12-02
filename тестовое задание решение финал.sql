CREATE DATABASE auditoria;
USE auditoria;

SELECT * FROM audience;
#1
SELECT
    count(distinct user_id) as mau
    from audience;
    
#2
SELECT AVG(daily_users) AS DAU
FROM (
    SELECT date,
           COUNT(DISTINCT user_id) AS daily_users
    FROM audience
    GROUP BY date
) AS t;    


#3
WITH users_nov1 AS (
    SELECT DISTINCT user_id
    FROM audience
    WHERE DATE(date) = '2023-11-01'
),

users_nov2 AS (
    SELECT DISTINCT user_id
    FROM audience
    WHERE DATE(date) = '2023-11-02'
)

SELECT
    COUNT(DISTINCT u2.user_id) * 100.0 /
    COUNT(DISTINCT u1.user_id) AS retention_d1
FROM users_nov1 u1
LEFT JOIN users_nov2 u2
    ON u1.user_id = u2.user_id;