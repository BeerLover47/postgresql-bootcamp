-- =============================================================================
-- Exercise 00: Let’s make UNION dance
-- Task: Combine pizza names from 'menu' and person names from 'person' into one list.
-- Concept: Set union (UNION) with column aliasing and composite sorting.
-- =============================================================================

SELECT 
    id AS object_id, 
    pizza_name AS object_name 
FROM menu
UNION 
SELECT 
    id, 
    name 
FROM person
ORDER BY object_id, object_name;

