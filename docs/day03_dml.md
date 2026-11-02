# Day 03 — Модификация данных (DML: INSERT, UPDATE, DELETE)

> **Автор:** Vladislav ([@BeerLover47](https://github.com/BeerLover47))  
> **Тема:** DML-операции (INSERT, UPDATE, DELETE), генерация ключей и массовая вставка

Шпаргалка по изменению данных в PostgreSQL: добавление новых записей, обновление цен, каскадное удаление с учетом внешних ключей (FK) и инструкция по сбросу базы к исходному состоянию.

---

## 1. Чем DML отличается от SELECT

* **SELECT** — только читает данные из базы, ничего в таблицах не меняет.
* **DML (Data Manipulation Language)** — команды, которые меняют содержимое таблиц:
  * `INSERT` — добавление новых строк;
  * `UPDATE` — изменение существующих строк;
  * `DELETE` — удаление строк.

---

## 2. Разница между UNION / EXCEPT и UNION ALL / EXCEPT ALL

Когда сравниваем наборы данных (например, заказы парней и девушек):
* `UNION` и `EXCEPT` работают с **уникальными** значениями (дубликаты схлопываются).
* `UNION ALL` и `EXCEPT ALL` учитывают **количество повторений**:
  * `UNION ALL` просто склеивает результаты в один список.
  * `EXCEPT ALL` вычитает строки по количеству (если пиццерия встречается 3 раза слева и 1 раз справа, в результате останется 2 строки).

---

## 3. Практика DML: вставка, обновление и удаление

### Вставка с динамическим ID (без хардкода)
Вместо того чтобы вручную вбивать цифры в `id`, вычисляем следующий свободный айдишник подзапросом:

```sql
INSERT INTO menu (id, pizzeria_id, pizza_name, price)
VALUES (
    (SELECT MAX(id) + 1 FROM menu),
    (SELECT id FROM pizzeria WHERE name = 'Dominos'),
    'sicilian pizza',
    900
);
```

### Вставка сразу нескольких строк (Multi-row INSERT)
Если вставляем две и более строки за раз, сдвигаем `MAX(id)` на `+1`, `+2` и так далее:

```sql
INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
VALUES 
    (
        (SELECT MAX(id) + 1 FROM person_visits),
        (SELECT id FROM person WHERE name = 'Denis'),
        (SELECT id FROM pizzeria WHERE name = 'Dominos'),
        '2022-01-08'
    ),
    (
        (SELECT MAX(id) + 2 FROM person_visits),
        (SELECT id FROM person WHERE name = 'Irina'),
        (SELECT id FROM pizzeria WHERE name = 'Dominos'),
        '2022-01-08'
    );
```

### Массовая вставка через `INSERT INTO ... SELECT`
Когда нужно создать одинаковые заказы для всех людей в базе, связываем `generate_series` и таблицу `person`:

```sql
INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT 
    (SELECT MAX(id) FROM person_order) + gs,
    p.id,
    (SELECT id FROM menu WHERE pizza_name = 'greek pizza'),
    '2022-02-25'
FROM generate_series(1, (SELECT COUNT(*) FROM person)) AS gs
JOIN person p ON p.id = gs;
```

### Обновление цен (`UPDATE`)
Уменьшаем цену на 10%:

```sql
UPDATE menu
SET price = price * 0.9
WHERE pizza_name = 'greek pizza';
```

### Удаление и порядок Foreign Keys (`DELETE`)
Если таблица `person_order` ссылается на `menu`, PostgreSQL не даст сразу удалить пиццу из `menu` (вылетит ошибка внешнего ключа).

**Правильный порядок удаления:**
1. Сначала удаляем дочерние строки (заказы, которые ссылаются на эту пиццу).
2. Только потом удаляем саму позицию из меню:

```sql
-- Шаг 1: чистим зависимые заказы
DELETE FROM person_order
WHERE order_date = '2022-02-25';

-- Шаг 2: теперь можно удалять саму пиццу
DELETE FROM menu
WHERE pizza_name = 'greek pizza';
```

---

## 4. Как вернуть базу в исходное состояние

Если во время экспериментов база переполнилась или надо накатить чистые таблицы перед проверкой:

```bash
# Дропаем все таблицы с каскадным удалением связей и накатываем model.sql заново:
psql -U dev -d school21 -c "DROP TABLE IF EXISTS person_order, person_visits, menu, person, pizzeria CASCADE;" && \
psql -U dev -d school21 -f materials/model.sql
```

**Проверка чистой базы:**
```sql
SELECT 'person' AS table_name, COUNT(*) FROM person
UNION ALL SELECT 'pizzeria', COUNT(*) FROM pizzeria
UNION ALL SELECT 'menu', COUNT(*) FROM menu
UNION ALL SELECT 'person_visits', COUNT(*) FROM person_visits
UNION ALL SELECT 'person_order', COUNT(*) FROM person_order;
```

Количество строк в дефолтной базе:
* `person`: 9
* `pizzeria`: 6
* `menu`: 18
* `person_visits`: 19
* `person_order`: 20

---

## 5. Задачи модуля Day 03

| Файл | Что отрабатывалось |
|:---|:---|
| [`day03_ex00.sql`](../day03/day03_ex00.sql) | Фильтрация цен в диапазоне от 800 до 1000 |
| [`day03_ex01.sql`](../day03/day03_ex01.sql) | Поиск незаказанных блюд через подзапрос `NOT IN` |
| [`day03_ex02.sql`](../day03/day03_ex02.sql) | CTE для получения названий и пиццерий забытых блюд |
| [`day03_ex03.sql`](../day03/day03_ex03.sql) | `EXCEPT ALL` и `UNION ALL`: разница в посещениях М и Ж |
| [`day03_ex04.sql`](../day03/day03_ex04.sql) | `EXCEPT` и `UNION`: разница в заказах М и Ж |
| [`day03_ex05.sql`](../day03/day03_ex05.sql) | `EXCEPT`: пиццерии, где Андрей был, но заказ не делал |
| [`day03_ex06.sql`](../day03/day03_ex06.sql) | Self-Join с условием `m2.id < m1.id` (одинаковые цены) |
| [`day03_ex07.sql`](../day03/day03_ex07.sql) | `INSERT INTO menu`: добавление греческой пиццы |
| [`day03_ex08.sql`](../day03/day03_ex08.sql) | `INSERT` с подзапросами: динамический id и поиск пиццерии |
| [`day03_ex09.sql`](../day03/day03_ex09.sql) | Multi-row `INSERT`: добавление визитов Дениса и Ирины |
| [`day03_ex10.sql`](../day03/day03_ex10.sql) | Multi-row `INSERT`: добавление заказов Дениса и Ирины |
| [`day03_ex11.sql`](../day03/day03_ex11.sql) | `UPDATE`: скидка 10% на пиццу |
| [`day03_ex12.sql`](../day03/day03_ex12.sql) | `INSERT INTO ... SELECT`: массовая вставка через `generate_series` |
| [`day03_ex13.sql`](../day03/day03_ex13.sql) | `DELETE`: удаление заказов и блюда с учетом FK |
