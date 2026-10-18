-- =============================================================================
-- Exercise 07: Data Intervals with Multi-condition CASE WHEN
-- Task: Return person id, name, and age interval ('interval #1', '#2', or '#3'),
--       sorted by interval_info in ascending order.
-- Concept: Multi-branch CASE WHEN expression, range checking, ORDER BY on alias.
-- =============================================================================

SELECT 
    id, 
    name,
    CASE 
        WHEN (age >= 10 AND age <= 20) THEN 'interval #1'
        WHEN (age > 20 AND age < 24) THEN 'interval #2' 
        ELSE 'interval #3'
    END AS interval_info
FROM person
ORDER BY interval_info ASC;

