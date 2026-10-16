-- =============================================================================
-- Exercise 02: Comparison operators vs BETWEEN
-- Task: Select pizzeria name and rating for ratings between 3.5 and 5.0 (inclusive),
--       ordered by rating. Written using two distinct syntax forms.
-- Concept: Relational operators (>=, <=) vs BETWEEN (inclusive range).
-- =============================================================================

-- Query 1: Using comparison operators
SELECT 
    name, 
    rating 
FROM pizzeria
WHERE rating >= 3.5 
  AND rating <= 5.0
ORDER BY rating ASC;

-- Query 2: Using the BETWEEN operator
SELECT 
    name, 
    rating 
FROM pizzeria
WHERE rating BETWEEN 3.5 AND 5.0
ORDER BY rating ASC;

