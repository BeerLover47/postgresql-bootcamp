-- =============================================================================
-- Exercise 03: Reformat to CTE
-- Task: Rewrite Exercise 01 calendar generator using CTE (Common Table Expression).
-- Concept: CTE with WITH clause, separating dataset generation from business logic.
-- =============================================================================

WITH m_date(missing_date) AS (
    SELECT generate_series(
        '2022-01-01'::date,
        '2022-01-10'::date,
        '1 day'::interval
    )
)
SELECT 
    m_date.missing_date::date
FROM m_date
LEFT JOIN person_visits 
    ON m_date.missing_date = person_visits.visit_date
   AND (person_id = 1 OR person_id = 2)
WHERE visit_date IS NULL
ORDER BY missing_date;

