-- =============================================================================
-- Exercise 08: Migrate JOIN to NATURAL JOIN
-- Task: Rewrite ex07 using NATURAL JOIN instead of standard JOIN ON.
-- Concept: NATURAL JOIN matches columns by identical name; subquery aliasing (person_id AS id).
-- =============================================================================

SELECT 
    order_date, 
    CONCAT(person.name, ' (age:', person.age, ')') AS person_information 
FROM person
NATURAL JOIN (
    SELECT 
        person_id AS id, 
        order_date 
    FROM person_order
) AS order_date
ORDER BY order_date ASC, person_information ASC;

