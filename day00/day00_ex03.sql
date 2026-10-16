-- =============================================================================
-- Exercise 03: Deduplication and Disjunction
-- Task: Return unique person IDs who visited pizzerias between 2022-01-06 and
--       2022-01-09 OR visited pizzeria with ID = 2. Sorted descending.
-- Concept: DISTINCT set elimination, OR disjunction, DESC ordering.
-- =============================================================================

SELECT DISTINCT 
    person_id 
FROM person_visits
WHERE (visit_date BETWEEN '2022-01-06' AND '2022-01-09')
   OR pizzeria_id = 2
ORDER BY person_id DESC;

