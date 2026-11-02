-- =============================================================================
-- Exercise 10: New visits means new orders
-- Task: Register new orders of "sicilian pizza" from Denis and Irina on 2022-02-24.
-- Concept: Multi-row INSERT with dynamic menu_id resolution and primary key generation.
-- =============================================================================

INSERT INTO person_order (id, person_id, menu_id, order_date)
VALUES 
    (
        (SELECT MAX(id) + 1 FROM person_order),
        (SELECT id FROM person WHERE name = 'Denis'),
        (SELECT id FROM menu WHERE pizza_name = 'sicilian pizza'),
        '2022-02-24'
    ),
    (
        (SELECT MAX(id) + 2 FROM person_order),
        (SELECT id FROM person WHERE name = 'Irina'),
        (SELECT id FROM menu WHERE pizza_name = 'sicilian pizza'),
        '2022-02-24'
    );

