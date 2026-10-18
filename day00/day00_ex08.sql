-- =============================================================================
-- Exercise 08: Filtering Even Identifiers with Modulo Operator
-- Task: Return all columns from person_order where id is an even number,
--       sorted by id in ascending order.
-- Concept: Modulo arithmetic operator (id % 2 = 0) in WHERE predicate.
-- =============================================================================

SELECT * 
FROM person_order
WHERE id % 2 = 0
ORDER BY id;

