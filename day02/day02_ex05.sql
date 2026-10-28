-- =============================================================================
-- Exercise 05: Investigate Person Data
-- Task: Find female customers older than 25 years old.
-- Concept: Filtering with logical AND predicate on demographic data.
-- =============================================================================

SELECT name
FROM person
WHERE gender = 'female' AND age > 25
ORDER BY name;

