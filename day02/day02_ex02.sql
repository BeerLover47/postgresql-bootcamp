-- =============================================================================
-- Exercise 02: FULL means ‘completely filled’
-- Task: Full outer join of persons and pizzerias for visits between Jan 1 and Jan 3, 2022.
-- Concept: FULL OUTER JOIN, handling NULL values via COALESCE, derived tables.
-- =============================================================================

SELECT 
    COALESCE(person.name, '-') AS person_name,
    visit_date::date,
    COALESCE(pizzeria.name, '-') AS pizzeria_name
FROM (
    SELECT visit_date, id, pizzeria_id, person_id
    FROM person_visits
    WHERE visit_date::date BETWEEN '2022-01-01' AND '2022-01-03'
) AS result_visit
FULL JOIN person ON person.id = result_visit.person_id
FULL JOIN pizzeria ON pizzeria.id = result_visit.pizzeria_id
ORDER BY person_name, visit_date, pizzeria_name;

