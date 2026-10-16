-- =============================================================================
-- Exercise 05: Correlated Subquery without JOIN / IN
-- Task: Return names of people who ordered items 13, 14, or 18 on 2022-01-07.
--       Explicitly forbidden: JOIN and IN clauses.
-- Concept: Correlated scalar subquery in SELECT, boolean disjunction substitution.
-- =============================================================================

SELECT
    (
        SELECT name 
        FROM person 
        WHERE person.id = person_order.person_id
    ) AS name
FROM person_order
WHERE (menu_id = 13 OR menu_id = 14 OR menu_id = 18) 
  AND order_date = '2022-01-07';

