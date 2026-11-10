# Day 04 — Снапшоты данных (VIEW и MATERIALIZED VIEW)

> **Автор:** Vladislav ([@BeerLover47](https://github.com/BeerLover47))  
> **Тема:** Представления (VIEW), материализованные представления (MATERIALIZED VIEW), их обновление и разница множеств

Практическая шпаргалка по работе с виртуальными таблицами и снимками данных в PostgreSQL: когда использовать обычный VIEW, когда материализованный, как обновлять снимки и как находить пропуски в данных с помощью `generate_series`.

---

## 1. Обычный VIEW: виртуальная таблица

* **Что это:** сохранённый SQL-запрос под именем псевдо-таблицы.
* **Как работает:** каждый раз, когда мы пишем `SELECT * FROM v_my_view`, PostgreSQL под капотом подставляет исходный SQL-запрос и выполняет его заново на лету.
* **Память:** места на диске под данные не занимает вообще (хранится только сам текст запроса в системном каталоге).

### Пример создания:
```sql
CREATE VIEW v_persons_female AS 
SELECT * FROM person
WHERE gender = 'female';
```

### Пример вычисляемой витрины (расчёт скидок на лету):
```sql
CREATE VIEW v_price_with_discount AS
SELECT 
    p.name, 
    menu.pizza_name, 
    menu.price, 
    ROUND(price - price * 0.1) AS discount_price 
FROM person_order
JOIN person p ON p.id = person_order.person_id
JOIN menu ON menu.id = person_order.menu_id
ORDER BY p.name, pizza_name;
```

---

## 2. MATERIALIZED VIEW: физический снимок данных

* **Что это:** результат тяжёлого SQL-запроса, который вычисляется один раз и физически записывается на диск как настоящая таблица.
* **Зачем нужно:** когда запрос соединяет 5–10 таблиц или считает агрегаты по миллионам строк. Читать такой отчёт на лету каждую секунду — верная смерть для CPU базы данных. С матвью чтение происходит мгновенно, так как данные уже лежат на диске.
* **Минус:** данные в материализованном представлении статичны. Если в исходных таблицах что-то поменялось, в матвью останутся старые данные (рассинхрон).

### Создание со снимком данных (`WITH DATA`):
```sql
CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS
SELECT pizzeria.name AS pizzeria_name
FROM person
JOIN person_visits ON person.id = person_visits.person_id
JOIN pizzeria ON person_visits.pizzeria_id = pizzeria.id
JOIN menu ON pizzeria.id = menu.pizzeria_id
WHERE visit_date = '2022-01-08'
  AND price < 800
  AND person.name = 'Dmitriy'
WITH DATA;
```

---

## 3. Обновление снимка: `REFRESH MATERIALIZED VIEW`

Чтобы подтянуть свежие изменения из базовых таблиц в материализованное представление, выполняется ручной пересчёт:

```sql
REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;
```

> **DevOps-заметка:** В реальном продакшене `REFRESH` обычно вешают на планировщик (cron, Airflow, pg_cron) раз в час или раз в сутки ночью. Если на живой базе читатели не должны блокироваться во время пересчёта, используют режим `REFRESH MATERIALIZED VIEW CONCURRENTLY` (для этого на матвью должен быть создан уникальный индекс).

---

## 4. Симметрическая разность множеств (Symmetric Difference)

Симметрическая разность двух множеств $A$ и $B$ — это строки, которые есть **либо только в A, либо только в B**, но не в их пересечении.

В SQL формулируется через комбинацию `EXCEPT` и `UNION`:
$$(A \setminus B) \cup (B \setminus A)$$

```sql
CREATE VIEW v_symmetric_union AS
(
    SELECT person_id FROM person_visits WHERE visit_date = '2022-01-02'
    EXCEPT
    SELECT person_id FROM person_visits WHERE visit_date = '2022-01-06'
)
UNION
(
    SELECT person_id FROM person_visits WHERE visit_date = '2022-01-06'
    EXCEPT
    SELECT person_id FROM person_visits WHERE visit_date = '2022-01-02'
)
ORDER BY person_id;
```

---

## 5. Генерация временных рядов и поиск пропущенных дней

Чтобы найти даты за месяц, в которые в пиццерию никто не приходил:
1. Генерируем полный непрерывный календарь дней через `generate_series`.
2. Вычитаем через `EXCEPT` даты реальных визитов.

```sql
CREATE VIEW v_generated_dates AS
SELECT generated_date::date 
FROM generate_series('2022-01-01'::date, '2022-01-31'::date, '1 day'::interval) AS generated_date
ORDER BY generated_date;

-- Поиск дней без визитов:
SELECT generated_date AS missing_date FROM v_generated_dates
EXCEPT
SELECT visit_date FROM person_visits
ORDER BY missing_date;
```

---

## 6. Удаление представлений

Удаление объектов базы выполняется стандартными DDL-командами:

```sql
DROP VIEW v_generated_dates, v_persons_female, v_persons_male, v_price_with_discount, v_symmetric_union;
DROP MATERIALIZED VIEW mv_dmitriy_visits_and_eats;
```

