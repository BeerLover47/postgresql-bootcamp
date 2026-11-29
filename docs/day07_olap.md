# Day 07 — Аналитические запросы и агрегация (OLAP)

> **Автор:** Vladislav ([@BeerLover47](https://github.com/BeerLover47))  
> **Тема:** Агрегатные функции (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`), группировка `GROUP BY`, фильтрация групп `HAVING` и приведение типов `::numeric`

Практическая шпаргалка по агрегации данных и расчёту бизнес-метрик в PostgreSQL: от простых подсчётов и объединения разнородной статистики до ловушек целочисленного деления.

---

## 1. Агрегация и `GROUP BY`

Агрегатные функции сворачивают множество строк в одно итоговое значение для каждой группы:
* `COUNT(*)` — количество строк в группе;
* `SUM(...)` — сумма;
* `AVG(...)` — среднее значение;
* `MIN(...)` / `MAX(...)` — минимум и максимум.

```sql
SELECT 
    pizzeria.name,
    COUNT(*) AS count_of_orders,
    ROUND(AVG(menu.price), 2) AS average_price,
    MAX(menu.price) AS max_price,
    MIN(menu.price) AS min_price
FROM menu
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
JOIN person_order ON person_order.menu_id = menu.id
GROUP BY pizzeria.name
ORDER BY pizzeria.name;
```

---

## 2. Фильтрация групп: `WHERE` vs `HAVING`

По физическому конвейеру выполнения SQL:
`FROM` ➔ `JOIN` ➔ `WHERE` ➔ `GROUP BY` ➔ `HAVING` ➔ `SELECT` ➔ `ORDER BY`

* **`WHERE`** отсекает **сырые строки до группировки** (поэтому использовать там `COUNT(*)` нельзя — группы ещё не сформированы).
* **`HAVING`** фильтрует **уже готовые сгруппированные корзины**.

```sql
-- Люди, посетившие пиццерии более 3 раз (без использования WHERE):
SELECT person.name, COUNT(*) AS count_of_visits
FROM person
JOIN person_visits ON person_visits.person_id = person.id
GROUP BY name
HAVING COUNT(*) > 3;
```

---

## 3. Объединение статистики через CTE и `UNION ALL`

Когда нужно посчитать общий рейтинг заведений на основе двух независимых таблиц (`person_order` и `person_visits`), безопаснее всего агрегировать каждую таблицу отдельно, склеить через `UNION ALL` и просуммировать итог в финальном `SELECT`:

```sql
WITH top_orders AS (
    SELECT pizzeria.name, COUNT(*) AS count
    FROM person_order
    JOIN menu ON person_order.menu_id = menu.id
    JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
    GROUP BY name
),
top_visits AS (
    SELECT pizzeria.name, COUNT(*) AS count
    FROM person_visits
    JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
    GROUP BY name
),
sum_action AS (
    SELECT * FROM top_orders
    UNION ALL
    SELECT * FROM top_visits
)
SELECT name, SUM(count) AS total_count
FROM sum_action
GROUP BY name
ORDER BY total_count DESC, name ASC;
```

> **Почему именно так:** `UNION ALL` + `SUM(count)` автоматически корректно обрабатывает случай, когда у пиццерии были визиты, но не было ни одного заказа (не теряет строки, в отличие от `INNER JOIN`).

---

## 4. Явное приведение типов при делении (`::numeric`)

Классическая ловушка в PostgreSQL: **деление целого числа (`integer`) на целое число отбрасывает дробную часть** (например, `13 / 45 = 0`).

Чтобы формула считалась с точной дробью, перед делением делаем явный каст в `numeric`:

```sql
WITH person_comparison AS (
    SELECT 
        address,
        ROUND(MAX(age)::numeric - (MIN(age)::numeric / MAX(age)::numeric), 2) AS formula,
        ROUND(AVG(age), 2) AS average
    FROM person
    GROUP BY address
)
SELECT *, formula > average AS comparison
FROM person_comparison
ORDER BY address;
```
