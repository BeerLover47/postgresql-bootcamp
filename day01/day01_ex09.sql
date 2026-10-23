-- =============================================================================
-- Exercise 09: IN versus EXISTS
-- Task: Find pizzerias not visited by anyone using NOT IN and NOT EXISTS.
-- Concept: Anti-semi-join optimization: NOT IN vs correlated NOT EXISTS.
-- =============================================================================

-- Query 1: Using IN / NOT IN
SELECT name 
FROM pizzeria
WHERE id NOT IN (
    SELECT pizzeria_id 
    FROM person_visits
);

-- Query 2: Using EXISTS / NOT EXISTS
SELECT name 
FROM pizzeria
WHERE NOT EXISTS (
    SELECT 1 
    FROM person_visits 
    WHERE person_visits.pizzeria_id = pizzeria.id
);

