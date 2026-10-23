-- =============================================================================
-- Exercise 05: Did you hear about Cartesian Product?
-- Task: Generate all possible combinations between person and pizzeria tables.
-- Concept: Cartesian product (CROSS JOIN) producing |A| * |B| rows.
-- =============================================================================

SELECT * 
FROM person
CROSS JOIN pizzeria
ORDER BY person.id, pizzeria.id;

