-- =============================================================================
-- Exercise 03: Let's compare visits
-- Task: Find pizzerias visited more frequently by females or by males (preserving duplicates).
-- Concept: Multiset difference (EXCEPT ALL) and union (UNION ALL) via CTE.
-- =============================================================================

WITH all_visits AS (
    SELECT
        pizzeria.name AS pizzeria_name,
        person.gender
    FROM
        pizzeria
        JOIN person_visits ON person_visits.pizzeria_id = pizzeria.id
        JOIN person ON person.id = person_visits.person_id
)
(
    SELECT pizzeria_name FROM all_visits WHERE gender = 'female'
    EXCEPT ALL
    SELECT pizzeria_name FROM all_visits WHERE gender = 'male'
)
UNION ALL
(
    SELECT pizzeria_name FROM all_visits WHERE gender = 'male'
    EXCEPT ALL
    SELECT pizzeria_name FROM all_visits WHERE gender = 'female'
)
ORDER BY
    pizzeria_name;

