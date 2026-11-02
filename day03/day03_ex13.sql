-- =============================================================================
-- Exercise 13: Money back to our customers
-- Task: Delete all orders created in ex12, then delete "greek pizza" from menu.
-- Concept: Multi-step DELETE statement considering Foreign Key constraint dependencies.
-- =============================================================================

DELETE FROM person_order
WHERE order_date = '2022-02-25';

DELETE FROM menu
WHERE pizza_name = 'greek pizza';

