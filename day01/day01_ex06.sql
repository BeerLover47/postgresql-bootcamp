-- =============================================================================
-- Exercise 06: Lets see on “Hidden” Insights
-- Task: Find dates and person names for clients who both ordered and visited a pizzeria.
-- Concept: INTERSECT combined with INNER JOIN to substitute person_id with person.name.
-- =============================================================================

SELECT 
    person_order.order_date AS action_date, 
    person.name AS person_name 
FROM person_order
JOIN person 
    ON person.id = person_order.person_id
INTERSECT 
SELECT 
    person_visits.visit_date, 
    person.name 
FROM person_visits
JOIN person 
    ON person.id = person_visits.person_id
ORDER BY action_date ASC, person_name DESC;

