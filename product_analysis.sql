CREATE DATABASE product_analytics;
USE product_analytics;
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    signup_date DATE,
    source VARCHAR(50),
    applied VARCHAR(3),
    completed VARCHAR(3)
);

SHOW TABLES;

USE product_analytics;

INSERT INTO users
(user_id, signup_date, source, applied, completed)
VALUES
(101, '2026-11-01', 'Google', 'Yes', 'Yes'),
(102, '2026-11-01', 'LinkedIn', 'Yes', 'No'),
(103, '2026-11-02', 'Google', 'No', 'No'),
(104, '2026-11-02', 'Instagram', 'Yes', 'Yes'),
(105, '2026-11-03', 'LinkedIn', 'Yes', 'No'),
(106, '2026-11-03', 'Google', 'No', 'No'),
(107, '2026-11-04', 'Instagram', 'Yes', 'Yes'),
(108, '2026-11-04', 'Google', 'Yes', 'Yes'),
(109, '2026-11-05', 'LinkedIn', 'Yes', 'No'),
(110, '2026-11-05', 'Instagram', 'No', 'No'),
(111, '2026-11-06', 'Google', 'Yes', 'Yes'),
(112, '2026-11-06', 'LinkedIn', 'No', 'No'),
(113, '2026-11-07', 'Instagram', 'Yes', 'No'),
(114, '2026-11-07', 'Google', 'Yes', 'Yes'),
(115, '2026-11-08', 'LinkedIn', 'Yes', 'Yes');

SELECT * FROM users;

SELECT COUNT(*) AS total_users
FROM users;

SELECT COUNT(*) AS total_applications
FROM users
WHERE applied = 'Yes';

SELECT COUNT(*) AS total_completions
FROM users
WHERE completed = 'Yes';

SELECT source, COUNT(*) AS total_signups
FROM users
GROUP BY source
ORDER BY total_signups DESC;

SELECT *
FROM users
ORDER BY signup_date DESC;

SELECT DISTINCT source
FROM users;

SELECT *
FROM users
WHERE source IN ('Google', 'LinkedIn');

SELECT *

-- =====================================================
-- PROJECT: Product Signup & Challenge Completion Analysis
-- DATABASE: product_analytics
-- TABLE: users
-- DATASET: 15 fictional sample users
-- =====================================================


-- =====================================================
-- 1. VIEW ALL USERS
-- =====================================================

SELECT *
FROM users;


-- =====================================================
-- 2. FILTER USERS BY SOURCE
-- =====================================================

SELECT *
FROM users
WHERE source = 'Google'
   OR source = 'LinkedIn';


-- =====================================================
-- 3. FILTER USERS BY SIGNUP DATE
-- =====================================================

SELECT *
FROM users
WHERE signup_date BETWEEN '2026-11-01' AND '2026-11-05';


-- =====================================================
-- 4. SEARCH USERS USING PATTERN MATCHING
-- =====================================================

SELECT *
FROM users
WHERE source LIKE 'G%';


-- =====================================================
-- 5. CLASSIFY USERS BASED ON APPLICATION STATUS
-- =====================================================

SELECT
    user_id,
    source,
    applied,
    CASE
        WHEN applied = 'Yes' THEN 'Applied'
        ELSE 'Not Applied'
    END AS application_status
FROM users;


-- =====================================================
-- 6. TOTAL SIGNUPS
-- =====================================================

SELECT
    COUNT(*) AS total_signups
FROM users;


-- =====================================================
-- 7. TOTAL APPLICATIONS
-- =====================================================

SELECT
    COUNT(*) AS total_applications
FROM users
WHERE applied = 'Yes';


-- =====================================================
-- 8. TOTAL CHALLENGE COMPLETIONS
-- =====================================================

SELECT
    COUNT(*) AS total_completions
FROM users
WHERE completed = 'Yes';


-- =====================================================
-- 9. OVERALL APPLICATION AND COMPLETION METRICS
-- =====================================================

SELECT
    COUNT(*) AS total_signups,

    SUM(CASE
        WHEN applied = 'Yes' THEN 1
        ELSE 0
    END) AS total_applications,

    SUM(CASE
        WHEN completed = 'Yes' THEN 1
        ELSE 0
    END) AS total_completions,

    ROUND(
        SUM(CASE WHEN applied = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS application_conversion_percentage,

    ROUND(
        SUM(CASE WHEN completed = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 /
        NULLIF(SUM(CASE WHEN applied = 'Yes' THEN 1 ELSE 0 END), 0),
        2
    ) AS completion_conversion_percentage

FROM users;


-- =====================================================
-- 10. SIGNUPS BY SOURCE
-- =====================================================

SELECT
    source,
    COUNT(*) AS total_signups
FROM users
GROUP BY source
ORDER BY total_signups DESC;


-- =====================================================
-- 11. APPLICATIONS BY SOURCE
-- =====================================================

SELECT
    source,
    COUNT(*) AS total_applications
FROM users
WHERE applied = 'Yes'
GROUP BY source
ORDER BY total_applications DESC;


-- =====================================================
-- 12. APPLICATION CONVERSION BY SOURCE
-- =====================================================

SELECT
    source,
    COUNT(*) AS total_signups,

    SUM(CASE
        WHEN applied = 'Yes' THEN 1
        ELSE 0
    END) AS total_applications,

    ROUND(
        SUM(CASE WHEN applied = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS application_conversion_percentage

FROM users
GROUP BY source
ORDER BY application_conversion_percentage DESC;


-- =====================================================
-- 13. CHALLENGE COMPLETIONS BY SOURCE
-- =====================================================

SELECT
    source,
    COUNT(*) AS total_completions
FROM users
WHERE completed = 'Yes'
GROUP BY source
ORDER BY total_completions DESC;


-- =====================================================
-- 14. COMPLETION CONVERSION BY SOURCE
-- =====================================================

SELECT
    source,

    SUM(CASE
        WHEN applied = 'Yes' THEN 1
        ELSE 0
    END) AS total_applications,

    SUM(CASE
        WHEN completed = 'Yes' THEN 1
        ELSE 0
    END) AS total_completions,

    ROUND(
        SUM(CASE WHEN completed = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 /
        NULLIF(SUM(CASE WHEN applied = 'Yes' THEN 1 ELSE 0 END), 0),
        2
    ) AS completion_conversion_percentage

FROM users
GROUP BY source
ORDER BY completion_conversion_percentage DESC;
