-- =============================================================================
-- Exercise 09: Derived Table in FROM with Correlated Projections
-- Task: Return person names and pizzeria names for visits between 2022-01-07
--       and 2022-01-09 using a subquery in the FROM clause without any JOINs.
--       Sort by person_name ASC, pizzeria_name DESC.
-- Concept: Derived tables (inline views in FROM clause) and scalar subqueries.
-- =============================================================================

SELECT 
    (
        SELECT name 
        FROM person 
        WHERE person.id = pv.person_id
    ) AS person_name,
    (
        SELECT name 
        FROM pizzeria 
        WHERE pizzeria.id = pv.pizzeria_id
    ) AS pizzeria_name
FROM (
    SELECT person_id, pizzeria_id 
    FROM person_visits 
    WHERE visit_date BETWEEN '2022-01-07' AND '2022-01-09'
) AS pv
ORDER BY person_name ASC, pizzeria_name DESC;
