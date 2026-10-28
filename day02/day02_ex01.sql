-- =============================================================================
-- Exercise 01: Find data gaps
-- Task: Find missing visit dates from 2022-01-01 to 2022-01-10 for persons with id 1 or 2.
-- Concept: Calendar table generation using generate_series and LEFT JOIN anti-join.
-- =============================================================================

SELECT 
    missing_date::date
FROM generate_series('2022-01-01'::date, '2022-01-10'::date, '1 day'::interval) AS missing_date
LEFT JOIN person_visits 
    ON missing_date = visit_date 
   AND (person_id = 1 OR person_id = 2)
WHERE visit_date IS NULL
ORDER BY missing_date;

