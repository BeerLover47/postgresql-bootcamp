CREATE VIEW v_price_with_discount AS
SELECT p.name, menu.pizza_name, menu.price, ROUND(price - price * 0.1) AS discount_price FROM person_order
JOIN person p
ON p.id = person_order.person_id
JOIN menu
ON menu.id = person_order.menu_id
ORDER BY p.name, pizza_name;