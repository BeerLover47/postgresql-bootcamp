-- =============================================================================
-- Exercise 10: Find persons from one city
-- Task: Find pairs of people who live at the same address without duplicates.
-- Concept: Self-Join with strict id ordering (p1.id > p2.id) to eliminate mirror pairs.
-- =============================================================================

SELECT 
    p1.name AS person_name1,
    p2.name AS person_name2,
    p1.address AS common_address
FROM person p1
JOIN person p2 
    ON p2.address = p1.address 
   AND p1.id > p2.id
ORDER BY person_name1, person_name2, common_address;

