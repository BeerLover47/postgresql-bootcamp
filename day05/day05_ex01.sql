SET enable_seqscan = off;
EXPLAIN ANALYZE
SELECT m.pizza_name, name AS pizzeria_name FROM pizzeria pz
JOIN menu m
ON m.pizzeria_id = pz.id;
