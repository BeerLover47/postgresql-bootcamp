-- =============================================================================
-- Exercise 06: Conditional Projection with CASE WHEN
-- Task: Return names of people who ordered items 13, 14, or 18 on 2022-01-07,
--       and add calculated column 'check_name' returning TRUE if name is 'Denis'.
-- Concept: CASE WHEN condition expression with nested scalar subqueries.
-- =============================================================================

SELECT 
    (
        SELECT name 
        FROM person 
        WHERE person.id = person_order.person_id
    ) AS name,
    CASE 
        WHEN (
            SELECT name 
            FROM person 
            WHERE person.id = person_order.person_id
        ) = 'Denis' THEN TRUE
        ELSE FALSE
    END AS check_name
FROM person_order
WHERE (menu_id = 13 OR menu_id = 14 OR menu_id = 18) 
  AND order_date = '2022-01-07';

