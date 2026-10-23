-- =============================================================================
-- Exercise 03: “Hidden” Insights
-- Task: Find common dates and person IDs where a person both visited and ordered a pizza.
-- Concept: Set intersection (INTERSECT) to extract rows present in both relations.
-- =============================================================================

SELECT 
    order_date AS action_date, 
    person_id 
FROM person_order
INTERSECT 
SELECT 
    visit_date, 
    person_id 
FROM person_visits
ORDER BY action_date ASC, person_id DESC;

