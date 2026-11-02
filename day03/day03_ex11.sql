-- =============================================================================
-- Exercise 11: “Improve” a price for clients
-- Task: Change the price of "greek pizza" to -10% of its current value.
-- Concept: UPDATE statement with in-place arithmetic expression and WHERE filter.
-- =============================================================================

UPDATE menu
SET price = ROUND(price * 0.9)
WHERE pizza_name = 'greek pizza';

