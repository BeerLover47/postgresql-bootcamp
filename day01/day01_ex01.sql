-- =============================================================================
-- Exercise 01: UNION dance with subquery
-- Task: Combine person names and pizza names, ordering person names first, then pizza names.
-- Concept: UNION ALL preserves duplicates and ordering using isolated subqueries.
-- =============================================================================

SELECT name AS object_name 
FROM (
    SELECT name 
    FROM person 
    ORDER BY name
) AS person_subquery
UNION ALL
SELECT pizza_name AS object_name 
FROM (
    SELECT pizza_name 
    FROM menu 
    ORDER BY pizza_name
) AS menu_subquery;

