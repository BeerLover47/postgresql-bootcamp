-- =============================================================================
-- Exercise 02: Let's find forgotten pizza and pizzerias
-- Task: Retrieve pizza names, prices, and pizzeria names for all unsold pizzas from ex01.
-- Concept: CTE (Common Table Expression) combined with JOINs.
-- =============================================================================

WITH unsold_pizza AS (
    SELECT
        id AS menu_id
    FROM
        menu
    WHERE
        id NOT IN (
            SELECT
                menu_id
            FROM
                person_order
        )
)
SELECT
    m.pizza_name,
    m.price,
    piz.name AS pizzeria_name
FROM
    unsold_pizza u
    JOIN menu m ON m.id = u.menu_id
    JOIN pizzeria piz ON piz.id = m.pizzeria_id
ORDER BY
    m.pizza_name,
    m.price;

