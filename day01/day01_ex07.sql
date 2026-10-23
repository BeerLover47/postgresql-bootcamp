-- =============================================================================
-- Exercise 07: Just make a JOIN
-- Task: Format order dates and client details as 'Name (age:Age)'.
-- Concept: INNER JOIN with string formatting via CONCAT function.
-- =============================================================================

SELECT 
    person_order.order_date, 
    CONCAT(person.name, ' (age:', person.age, ')') AS person_information 
FROM person
JOIN person_order 
    ON person.id = person_order.person_id
ORDER BY order_date ASC, person_information ASC;

