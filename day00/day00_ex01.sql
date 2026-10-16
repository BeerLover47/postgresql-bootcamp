-- =============================================================================
-- Exercise 01: Multi-predicate filtering and sorting
-- Task: Select name and age of all female persons in 'Kazan', sorted by name.
-- Concept: Conjunctions (AND) in WHERE clause and lexical ORDER BY.
-- =============================================================================

SELECT 
    name, 
    age 
FROM person
WHERE address = 'Kazan' 
  AND gender = 'female'
ORDER BY name ASC;

