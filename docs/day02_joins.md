# Day 02 — Соединения таблиц (JOINs) и CTE

> **Автор:** Vladislav ([@BeerLover47](https://github.com/BeerLover47))  
> **Тема:** JOINs (INNER, LEFT, FULL), Anti-Join, generate_series, CTE, Self-Join

Краткая шпаргалка по соединению таблиц в PostgreSQL, поиску пропущенных данных, обобщенным табличным выражениям (CTE) и самосоединениям.

---

## 1. Основные виды JOIN

* **INNER JOIN** — оставляет только те строки, для которых нашлось совпадение в обеих таблицах по условию `ON`.
* **LEFT JOIN** — забирает **все** строки из левой таблицы. Если в правой таблице совпадений нет, её колонки заполняются `NULL`.
* **FULL JOIN** — берет все строки из обеих таблиц. Если совпадений нет с какой-либо стороны, подставляются `NULL`.

---

## 2. Поиск отсутствующих данных (Anti-Join)

Когда нужно найти записи из таблицы `A`, которых **нет** в таблице `B` (например, клиенты без заказов или пиццерии без визитов):

Делаем `LEFT JOIN` и отсекаем найденные через `WHERE b.id IS NULL`:

```sql
SELECT a.*
FROM table_a a
LEFT JOIN table_b b ON a.id = b.a_id
WHERE b.a_id IS NULL;
```

### Генерация календаря через `generate_series`
Если нужно найти дни, в которые никто не приходил (пропуски в датах), генерируем календарную шкалу и джойним к ней фактические события:

```sql
SELECT calendar_date::date AS missing_date
FROM generate_series('2022-01-01'::date, '2022-01-10'::date, '1 day'::interval) AS calendar_date
LEFT JOIN events e 
    ON calendar_date = e.event_date 
   AND (e.user_id = 1 OR e.user_id = 2)
WHERE e.event_date IS NULL
ORDER BY missing_date;
```

> **Важно:** Фильтры правой таблицы (`e.user_id = ...`) нужно писать именно внутри `ON`, а не в `WHERE`. Если засунуть их в `WHERE`, то строки с `NULL` сразу отсекутся, и `LEFT JOIN` превратится в обычный `INNER JOIN`.

---

## 3. FULL JOIN и замена NULL через COALESCE

`FULL JOIN` объединяет обе стороны, оставляя `NULL`, где не было пары. Чтобы в отчете вместо пустых мест (`NULL`) выводить понятные прочерки или дефолтные значения, используется функция `COALESCE`:

```sql
SELECT 
    COALESCE(p.name, '-') AS person_name,
    COALESCE(pz.name, '-') AS pizzeria_name
FROM person p
FULL JOIN person_visits pv ON p.id = pv.person_id
FULL JOIN pizzeria pz ON pz.id = pv.pizzeria_id;
```

`COALESCE(a, b, c)` просто возвращает первое значение из списка, которое не `NULL`.

---

## 4. CTE (Common Table Expressions) — WITH .. AS

CTE позволяет вынести громоздкий подзапрос наверх и дать ему понятное имя. Код читается сверху вниз, а не как матрёшка из подзапросов.

```sql
WITH filtered_users AS (
    SELECT id, name 
    FROM users 
    WHERE status = 'active'
),
top_orders AS (
    SELECT user_id, amount 
    FROM orders 
    WHERE amount > 5000
)
SELECT u.name, o.amount
FROM filtered_users u
JOIN top_orders o ON u.id = o.user_id;
```

---

## 5. Самосоединение (Self-Join)

Иногда нужно объединить таблицу саму с собой — например, найти людей из одного города или пиццы с одинаковой ценой.

Чтобы строка не соединялась сама с собой и чтобы не плодить зеркальные дубли (пара `A-B` и пара `B-A`), в условии соединения используют строгое неравенство по `id`:

```sql
SELECT 
    p1.name AS person_1,
    p2.name AS person_2,
    p1.city
FROM person p1
JOIN person p2 
    ON p1.city = p2.city 
   AND p1.id > p2.id
ORDER BY 1, 2;
```

Условие `p1.id > p2.id` гарантирует, что каждая уникальная пара встретится ровно один раз.

---

## 6. Задачи модуля Day 02

| Файл | Что отрабатывалось |
|:---|:---|
| [`day02_ex00.sql`](../day02/day02_ex00.sql) | Anti-Join: пиццерии, которые никто не посещал |
| [`day02_ex01.sql`](../day02/day02_ex01.sql) | `generate_series` + `LEFT JOIN`: пропущенные дни визитов |
| [`day02_ex02.sql`](../day02/day02_ex02.sql) | `FULL JOIN` + `COALESCE`: список всех людей и пиццерий за период |
| [`day02_ex03.sql`](../day02/day02_ex03.sql) | Переписывание генератора дат на CTE |
| [`day02_ex04.sql`](../day02/day02_ex04.sql) | `INNER JOIN`: поиск цен на определенные пиццы |
| [`day02_ex05.sql`](../day02/day02_ex05.sql) | Фильтрация по нескольким полям (женщины старше 25) |
| [`day02_ex06.sql`](../day02/day02_ex06.sql) | Соединение 4 таблиц: заказы конкретных людей |
| [`day02_ex07.sql`](../day02/day02_ex07.sql) | Джойны с условиями по бюджету и дате |
| [`day02_ex08.sql`](../day02/day02_ex08.sql) | Несколько CTE для поэтапной фильтрации заказов |
| [`day02_ex09.sql`](../day02/day02_ex09.sql) | `INTERSECT`: пересечение множеств клиентов по типам пицц |
| [`day02_ex10.sql`](../day02/day02_ex10.sql) | `Self-Join` (`p1.id > p2.id`): поиск пар людей из одного города |
