-- =============================================================================
-- Exercise 10: Global JOIN
-- Task: Retrieve customer names, ordered pizza names, and corresponding pizzeria names.
-- Concept: Multi-table relational join chain (person -> person_order -> menu -> pizzeria).
-- =============================================================================

SELECT 
    person.name AS person_name, 
    menu.pizza_name, 
    pizzeria.name AS pizzeria_name 
FROM pizzeria
JOIN menu 
    ON pizzeria.id = menu.pizzeria_id
JOIN person_order 
    ON menu.id = person_order.menu_id
JOIN person 
    ON person.id = person_order.person_id
ORDER BY person_name, pizza_name, pizzeria_name;

