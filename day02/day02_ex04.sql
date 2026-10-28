-- =============================================================================
-- Exercise 04: Find favourite pizzas
-- Task: Retrieve pizzerias and prices offering mushroom or pepperoni pizza.
-- Concept: Filtering with CTE, relational INNER JOIN between menu and pizzeria.
-- =============================================================================

WITH p_name AS (
    SELECT pizza_name, price, pizzeria_id
    FROM menu
    WHERE pizza_name = 'mushroom pizza' OR pizza_name = 'pepperoni pizza'
)
SELECT 
    p_name.pizza_name,
    pizzeria.name AS pizzeria_name,
    price
FROM p_name
JOIN pizzeria ON pizzeria.id = p_name.pizzeria_id
ORDER BY pizza_name, pizzeria_name;

