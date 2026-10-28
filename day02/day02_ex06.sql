-- =============================================================================
-- Exercise 06: Favourite pizzas for Denis and Anna
-- Task: Find pizza names and pizzerias ordered by Denis or Anna.
-- Concept: Multi-table relational navigation (menu -> pizzeria -> person_order -> person).
-- =============================================================================

SELECT 
    menu.pizza_name,
    pizzeria.name AS pizzeria_name
FROM menu
JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
JOIN person_order ON menu.id = person_order.menu_id
JOIN person ON person_order.person_id = person.id
WHERE person.name = 'Denis' OR person.name = 'Anna'
ORDER BY pizza_name, pizzeria_name;

