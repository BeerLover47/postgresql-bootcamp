-- =============================================================================
-- Exercise 01: Let's find forgotten menus
-- Task: Find menu identifiers that were never ordered by anyone.
-- Concept: Subquery anti-filtering with NOT IN without JOIN.
-- =============================================================================

SELECT
    id AS menu_id
FROM
    menu
WHERE
    id NOT IN (
        SELECT
            menu_id
        FROM
            person_order
    )
ORDER BY
    menu_id;

