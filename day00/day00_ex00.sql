-- =============================================================================
-- Exercise 00: First steps into SQL world
-- Task: Select name and age of all persons living in 'Kazan'.
-- Concept: Basic SELECT projection and WHERE clause equality filtering.
-- =============================================================================

SELECT 
    name, 
    age 
FROM person
WHERE address = 'Kazan';

