# Day 06 — Интеграция бизнес-фичи и целостность данных

> **Автор:** Vladislav ([@BeerLover47](https://github.com/BeerLover47))  
> **Тема:** Проектирование новой таблицы скидок, генерация ключей (ROW_NUMBER, SEQUENCE), ограничения (CHECK, DEFAULT) и комментарии

Практическая шпаргалка по внедрению новой функциональности в существующую схему базы данных: как связать клиентов и пиццерии через персональные скидки, как защитить данные ограничениями и как управлять автоинкрементом через последовательности (`SEQUENCE`).

---

## 1. Проектирование таблицы с внешними ключами

Для хранения персональных скидок клиентов создаётся связующая таблица `person_discounts`:

```sql
CREATE TABLE person_discounts (
    id bigint PRIMARY KEY,
    person_id bigint,
    pizzeria_id bigint,
    discount numeric,
    CONSTRAINT fk_person_discounts_person_id FOREIGN KEY (person_id) REFERENCES person(id),
    CONSTRAINT fk_person_discounts_pizzeria_id FOREIGN KEY (pizzeria_id) REFERENCES pizzeria(id)
);
```

---

## 2. Массовый расчёт и вставка данных (DML с логикой CASE)

Скидка рассчитывается по числу заказов клиента в конкретной пиццерии:
* 1 заказ ➔ **10.5%**
* 2 заказа ➔ **22%**
* Более 2 заказов ➔ **30%**

Для генерации первичного ключа `id` на лету используется оконная функция `ROW_NUMBER() OVER ()`:

```sql
INSERT INTO person_discounts (id, person_id, pizzeria_id, discount)
SELECT 
    ROW_NUMBER() OVER () AS id, 
    po.person_id, 
    m.pizzeria_id,
    CASE 
        WHEN COUNT(*) = 1 THEN 10.5
        WHEN COUNT(*) = 2 THEN 22 
        ELSE 30
    END AS discount
FROM person_order po
JOIN menu m ON po.menu_id = m.id
GROUP BY po.person_id, m.pizzeria_id;
```

---

## 3. Расчёт итоговой цены со скидкой

При соединении таблиц вычисляется фактическая цена пиццы с округлением:

```sql
SELECT 
    person.name AS name, 
    menu.pizza_name AS pizza_name, 
    menu.price AS price, 
    ROUND((price - (price * discount / 100)), 0) AS discount_price, 
    pizzeria.name AS pizzeria_name
FROM person_order
JOIN person ON person.id = person_order.person_id
JOIN menu ON menu.id = person_order.menu_id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
JOIN person_discounts ON person_discounts.person_id = person.id
                     AND person_discounts.pizzeria_id = pizzeria.id
ORDER BY name, pizza_name;
```

---

## 4. Ограничения целостности (Data Integrity Constraints)

Чтобы база данных отвергала некорректные значения, навешиваются `CHECK`-ограничения и значения по умолчанию:

```sql
-- Запрет NULL-значений
ALTER TABLE person_discounts ADD CONSTRAINT ch_nn_person_id CHECK (person_id IS NOT NULL);
ALTER TABLE person_discounts ADD CONSTRAINT ch_nn_pizzeria_id CHECK (pizzeria_id IS NOT NULL);
ALTER TABLE person_discounts ADD CONSTRAINT ch_nn_discount CHECK (discount IS NOT NULL);

-- Значение по умолчанию
ALTER TABLE person_discounts ALTER COLUMN discount SET DEFAULT 0;

-- Диапазон скидки от 0 до 100%
ALTER TABLE person_discounts ADD CONSTRAINT ch_range_discount CHECK (discount BETWEEN 0 AND 100);
```

---

## 5. Документирование схемы (COMMENT ON)

В боевых СУБД описание таблиц и колонок встраивается прямо в системный каталог PostgreSQL:

```sql
COMMENT ON TABLE person_discounts IS 'Personal discount table for customers and pizzerias';
COMMENT ON COLUMN person_discounts.id IS 'Primary key for discounts records';
COMMENT ON COLUMN person_discounts.person_id IS 'Identifier person';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Identifier pizzeria';
COMMENT ON COLUMN person_discounts.discount IS 'Discount percentage';
```

---

## 6. Управление автоинкрементом: `SEQUENCE`

Чтобы колонка `id` автоматически заполнялась при новых вставках:
1. Создаём последовательность `CREATE SEQUENCE`.
2. Назначаем её в качестве `DEFAULT nextval(...)`.
3. Синхронизируем счётчик через `setval()` со следующим свободным числом:

```sql
CREATE SEQUENCE seq_person_discounts START WITH 1;
ALTER TABLE person_discounts ALTER COLUMN id SET DEFAULT nextval('seq_person_discounts');
SELECT setval('seq_person_discounts', (SELECT COUNT(*) + 1 FROM person_discounts));
```
