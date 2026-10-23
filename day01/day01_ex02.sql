-- =============================================================================
-- Exercise 02: Duplicates or not duplicates
-- Task: Return unique pizza names from the menu without using DISTINCT keyword.
-- Concept: Mathematical set property of UNION — automatically eliminates duplicate rows.
-- =============================================================================

SELECT pizza_name 
FROM menu
UNION 
SELECT pizza_name 
FROM menu
ORDER BY pizza_name DESC;

