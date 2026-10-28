-- =============================================================================
-- Exercise 09: Who loves cheese and pepperoni?
-- Task: Find female customers who ordered BOTH pepperoni AND cheese pizza.
-- Concept: Set intersection (INTERSECT) over complex relational joins.
-- =============================================================================

SELECT person.name
FROM person
JOIN person_order ON person.id = person_order.person_id
JOIN menu ON person_order.menu_id = menu.id
WHERE gender = 'female' AND pizza_name = 'pepperoni pizza'
INTERSECT
SELECT person.name
FROM person
JOIN person_order ON person.id = person_order.person_id
JOIN menu ON person_order.menu_id = menu.id
WHERE gender = 'female' AND pizza_name = 'cheese pizza'
ORDER BY name;

