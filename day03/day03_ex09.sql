-- =============================================================================
-- Exercise 09: New pizza means new visits
-- Task: Record new visits to Dominos by Denis and Irina on 2022-02-24.
-- Concept: Multi-row INSERT statement with dynamic primary keys and scalar subqueries.
-- =============================================================================

INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
VALUES 
    (
        (SELECT MAX(id) + 1 FROM person_visits),
        (SELECT id FROM person WHERE name = 'Denis'),
        (SELECT id FROM pizzeria WHERE name = 'Dominos'),
        '2022-02-24'
    ),
    (
        (SELECT MAX(id) + 2 FROM person_visits),
        (SELECT id FROM person WHERE name = 'Irina'),
        (SELECT id FROM pizzeria WHERE name = 'Dominos'),
        '2022-02-24'
    );

