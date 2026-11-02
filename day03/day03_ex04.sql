-- =============================================================================
-- Exercise 04: Let's compare orders
-- Task: Find union of pizzerias ordered exclusively by females and exclusively by males.
-- Concept: Distinct set difference (EXCEPT) and set union (UNION).
-- =============================================================================

WITH all_orders AS (
    SELECT
        pizzeria.name AS pizzeria_name,
        person.gender
    FROM
        pizzeria
        JOIN menu ON pizzeria.id = menu.pizzeria_id
        JOIN person_order ON menu.id = person_order.menu_id
        JOIN person ON person_order.person_id = person.id
)
(
    SELECT pizzeria_name FROM all_orders WHERE gender = 'female'
    EXCEPT
    SELECT pizzeria_name FROM all_orders WHERE gender = 'male'
)
UNION
(
    SELECT pizzeria_name FROM all_orders WHERE gender = 'male'
    EXCEPT
    SELECT pizzeria_name FROM all_orders WHERE gender = 'female'
)
ORDER BY
    pizzeria_name;

