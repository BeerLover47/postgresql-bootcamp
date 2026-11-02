-- =============================================================================
-- Exercise 07: Let's cook a new type of pizza
-- Task: Add "greek pizza" (id = 19, price = 800) into Dominos (pizzeria_id = 2).
-- Concept: Basic INSERT INTO with explicit column mapping.
-- =============================================================================

INSERT INTO menu (id, pizzeria_id, pizza_name, price)
VALUES (19, 2, 'greek pizza', 800);

