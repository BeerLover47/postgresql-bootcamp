-- =============================================================================
-- Exercise 04: Difference? Yep, let's find the difference between multisets.
-- Task: Find difference between person_order and person_visits on '2022-01-07' keeping duplicates.
-- Concept: Multiset difference (EXCEPT ALL) subtracting occurrence counts.
-- =============================================================================

SELECT person_id 
FROM person_order
WHERE order_date = '2022-01-07'
EXCEPT ALL 
SELECT person_id 
FROM person_visits
WHERE visit_date = '2022-01-07';

