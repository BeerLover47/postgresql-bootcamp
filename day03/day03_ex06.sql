-- =============================================================================
-- Exercise 06: Find price-similarity pizzas
-- Task: Find matching pizza names with identical price from different pizzerias without mirrored duplicates.
-- Concept: Self-Join with primary key inequality (m2.id < m1.id) to eliminate symmetry.
-- =============================================================================

SELECT
    m1.pizza_name,
    p1.name AS pizzeria_name_1,
    p2.name AS pizzeria_name_2,
    m1.price
FROM
    menu m1
    JOIN menu m2 ON m2.price = m1.price
        AND m2.pizza_name = m1.pizza_name
        AND m2.id < m1.id
    JOIN pizzeria p1 ON p1.id = m1.pizzeria_id
    JOIN pizzeria p2 ON p2.id = m2.pizzeria_id
ORDER BY
    m1.pizza_name;

