WITH top_orders AS
  (SELECT pizzeria.name,
          COUNT(*) AS count
   FROM person_order
   JOIN menu ON person_order.menu_id = menu.id
   JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
   GROUP BY name
   ORDER BY count DESC),
     top_visits AS
  (SELECT pizzeria.name,
          COUNT(*) AS count
   FROM person_visits
   JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
   GROUP BY name
   ORDER BY count DESC),
     sum_action AS
  (SELECT *
   FROM top_orders
   UNION ALL SELECT *
   FROM top_visits)
SELECT name,
       SUM(count) AS total_count
FROM sum_action
GROUP BY name
ORDER BY total_count DESC,
         name ASC;