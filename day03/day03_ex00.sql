-- =============================================================================
-- Exercise 00: Let's find appropriate prices for Kate
-- Task: Find appropriate pizza names, prices, pizzeria names and visit dates for Kate (800-1000).
-- Concept: Multi-table JOIN with BETWEEN range filtering.
-- =============================================================================

SELECT
    menu.pizza_name,
    menu.price,
    pizzeria.name AS pizzeria_name,
    person_visits.visit_date
FROM
    menu
    JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
    JOIN person_visits ON pizzeria.id = person_visits.pizzeria_id
    JOIN person ON person_visits.person_id = person.id
WHERE
    person.name = 'Kate'
    AND price BETWEEN 800 AND 1000
ORDER BY
    pizza_name,
    price,
    pizzeria_name;

