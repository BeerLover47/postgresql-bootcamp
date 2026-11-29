WITH top_orders AS
  (SELECT pizzeria.name,
          COUNT(*) AS count,
          'order' AS action_type
   FROM person_order
   JOIN menu ON person_order.menu_id = menu.id
   JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
   GROUP BY name
   ORDER BY count DESC
   LIMIT 3),
     top_visits AS
  (SELECT pizzeria.name,
          COUNT(*) AS count,
          'visit' AS action_type
   FROM person_visits
   JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
   GROUP BY name
   ORDER BY count DESC
   LIMIT 3)
SELECT *
FROM top_orders
UNION ALL
SELECT *
FROM top_visits
ORDER BY action_type ASC,
         count DESC;