-- =============================================================================
-- Exercise 00: Move to the LEFT, move to the RIGHT
-- Task: Find pizzerias that have never been visited by customers.
-- Concept: LEFT JOIN with IS NULL filter (anti-join pattern).
-- =============================================================================

SELECT 
    pizzeria.name, 
    pizzeria.rating 
FROM pizzeria
LEFT JOIN person_visits ON person_visits.pizzeria_id = pizzeria.id
WHERE person_visits.pizzeria_id IS NULL;

