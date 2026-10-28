-- =============================================================================
-- Exercise 08: Continuing to research data
-- Task: Find men from Moscow or Samara who ordered pepperoni or mushroom pizza.
-- Concept: Multiple CTEs architecture with bridge table joining and DESC sorting.
-- =============================================================================

WITH p(pizza) AS (
    SELECT id
    FROM menu
    WHERE pizza_name = 'pepperoni pizza' OR pizza_name = 'mushroom pizza'
),
c(name) AS (
    SELECT name, id
    FROM person
    WHERE (address = 'Moscow' OR address = 'Samara')
      AND gender = 'male'
)
SELECT c.name
FROM c
JOIN person_order ON person_order.person_id = c.id
JOIN p ON person_order.menu_id = p.pizza
ORDER BY c.name DESC;

