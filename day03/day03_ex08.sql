-- =============================================================================
-- Exercise 08: Let's cook a new type of pizza with more dynamics
-- Task: Add "sicilian pizza" (price = 900) into Dominos calculating ID dynamically.
-- Concept: INSERT INTO with subqueries for scalar dynamic values (MAX + 1 and foreign key lookup).
-- =============================================================================

INSERT INTO menu (id, pizzeria_id, pizza_name, price)
VALUES (
    (SELECT MAX(id) + 1 FROM menu),
    (SELECT id FROM pizzeria WHERE name = 'Dominos'),
    'sicilian pizza',
    900
);

