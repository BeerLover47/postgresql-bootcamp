-- =============================================================================
-- Exercise 07: Cheapest pizzeria for Dmitriy
-- Task: Find the pizzeria Dmitriy visited on 2022-01-08 with a pizza under 800 rubles.
-- Concept: Multi-criteria filtering across visits, pizzerias, and menu items.
-- =============================================================================

SELECT pizzeria.name AS pizzeria_name
FROM person
JOIN person_visits ON person.id = person_visits.person_id
JOIN pizzeria ON person_visits.pizzeria_id = pizzeria.id
JOIN menu ON pizzeria.id = menu.pizzeria_id
WHERE visit_date = '2022-01-08'
  AND price < 800
  AND person.name = 'Dmitriy';

