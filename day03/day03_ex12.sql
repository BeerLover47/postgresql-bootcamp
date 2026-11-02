-- =============================================================================
-- Exercise 12: New orders are coming!
-- Task: Register orders for "greek pizza" for ALL persons on 2022-02-25.
-- Concept: INSERT INTO ... SELECT pattern with generate_series and correlated sequence.
-- =============================================================================

INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT
    (SELECT MAX(id) FROM person_order) + gen,
    gen,
    (SELECT id FROM menu WHERE pizza_name = 'greek pizza'),
    '2022-02-25'
FROM GENERATE_SERIES((SELECT MIN(id) FROM person), (SELECT MAX(id) FROM person)) AS gen;

