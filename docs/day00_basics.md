# Day 00 — Реляционная модель и базовый SQL

> **Автор:** Vladislav ([@BeerLover47](https://github.com/BeerLover47))  
> **Модуль:** Day 00 — Basics (Relational Model & SQL Fundamentals)

Инженерный конспект по основам реляционной модели и синтаксису SQL. Разбор сквозной схемы данных пиццерии, порядка выполнения SELECT внутри PostgreSQL и трёхзначной логики с NULL.

---

## 1. Сквозная схема данных пиццерии

Базовой предметной областью почти всего буткемпа (с Day 00 по Day 09) является вымышленная сеть пиццерий, состоящая из 5 взаимосвязанных таблиц:

```mermaid
erDiagram
    pizzeria ||--o{ menu : "содержит позиции"
    pizzeria ||--o{ person_visits : "принимает визиты"
    person ||--o{ person_visits : "совершает визиты"
    person ||--o{ person_order : "оформляет заказы"
    menu ||--o{ person_order : "включает блюдо"

    person {
        bigint id PK
        varchar name "NOT NULL"
        integer age "NOT NULL, DEFAULT 10"
        varchar gender "CHECK (gender IN ('female', 'male'))"
        varchar address
    }

    pizzeria {
        bigint id PK
        varchar name "NOT NULL"
        numeric rating "CHECK (rating BETWEEN 0 AND 5)"
    }

    menu {
        bigint id PK
        bigint pizzeria_id FK "REFERENCES pizzeria(id)"
        varchar pizza_name "NOT NULL"
        numeric price "NOT NULL, DEFAULT 1"
    }

    person_visits {
        bigint id PK
        bigint person_id FK "REFERENCES person(id)"
        bigint pizzeria_id FK "REFERENCES pizzeria(id)"
        date visit_date "NOT NULL, DEFAULT current_date"
    }

    person_order {
        bigint id PK
        bigint person_id FK "REFERENCES person(id)"
        bigint menu_id FK "REFERENCES menu(id)"
        date order_date "NOT NULL, DEFAULT current_date"
    }
```

### Как устроены таблицы
* **Справочники:** `person` (клиенты), `pizzeria` (заведения), `menu` (пиццы и цены).
* **События:** `person_visits` (кто и когда приходил) и `person_order` (кто и когда покупал пиццу).

> ⚠️ **Важный момент:** таблицы `person_visits` и `person_order` между собой **не связаны внешними ключами**.  
> Человек мог сделать заказ онлайн без визита, либо зайти в пиццерию и ничего не купить. Если пытаться связать их через `JOIN` без единого связующего контекста, получится декартово произведение строк.

---

## 2. В каком порядке PostgreSQL выполняет запрос

Синтаксический порядок написания запроса не совпадает с тем, как движок базы его реально исполняет:

```
Как пишем в редакторе: SELECT -> FROM -> WHERE -> GROUP BY -> HAVING -> ORDER BY -> LIMIT
Как выполняет PostgreSQL: FROM -> ON -> JOIN -> WHERE -> GROUP BY -> HAVING -> SELECT -> DISTINCT -> ORDER BY -> LIMIT
```

### Шаги выполнения:
1. **`FROM`**: выбор таблиц-источников данных.
2. **`ON`**: условие для соединения строк.
3. **`JOIN`**: объединение таблиц.
4. **`WHERE`**: фильтрация строк по условию (срабатывает ДО группировки).
5. **`GROUP BY`**: разделение строк на группы.
6. **`HAVING`**: фильтрация уже сгруппированных строк (по `COUNT`, `SUM` и т.д.).
7. **`SELECT`**: расчет вычисляемых полей и выбор нужных колонок.
8. **`DISTINCT`**: удаление повторяющихся строк.
9. **`ORDER BY`**: сортировка результата.
10. **`LIMIT / OFFSET`**: отсечение лишних строк в выдаче.

> **Почему нельзя использовать алиас из `SELECT` в блоке `WHERE`?**  
> Потому что блок `WHERE` выполняется на 4-м шаге, а `SELECT` — только на 7-м. На этапе фильтрации база еще ничего не знает про псевдоним, созданный в `SELECT`.

---

## 3. Трёхзначная логика и NULL

В SQL `NULL` означает «значение неизвестно». Это не ноль и не пустая строка.

Из-за этого стандартные булевы проверки (`TRUE` / `FALSE`) дополняются третьим состоянием — **`UNKNOWN`**:

| Выражение | Результат | Почему |
|---|:---:|---|
| `NULL = NULL` | **`UNKNOWN`** | Два неизвестных значения могут быть как равны, так и нет |
| `NULL <> NULL` | **`UNKNOWN`** | То же самое |
| `x = NULL` | **`UNKNOWN`** | Сравнение с неизвестным дает неизвестность |
| `TRUE AND UNKNOWN` | **`UNKNOWN`** | Зависит от второго значения |
| `FALSE AND UNKNOWN` | **`FALSE`** | Ложь перевешивает в конъюнкции |
| `TRUE OR UNKNOWN` | **`TRUE`** | Истина перевешивает в дизъюнкции |

> Блок `WHERE` оставляет только те строки, условие для которых дало строго **`TRUE`**.  
> Строки с результатом `FALSE` и `UNKNOWN` отбрасываются.  
> Поэтому запрос `WHERE age = NULL` не вернет ничего. Для проверки пропусков нужно писать `IS NULL` или `IS NOT NULL`.

---

## 4. Скалярные коррелированные подзапросы

Обычный подзапрос выполняется один раз для всего запроса.  
**Коррелированный подзапрос** ссылается на значение из строки внешней таблицы и выполняется заново для каждой строки:

```sql
SELECT 
    (SELECT name 
     FROM person 
     WHERE person.id = person_order.person_id) AS name
FROM person_order;
```

### Как это работает под капотом:
1. База берет строку из `person_order`.
2. Смотрит значение `person_id` (например, `4`).
3. Подставляет его в подзапрос: `WHERE person.id = 4`.
4. Находит имя `Denis` в таблице `person` и выводит.
5. Переходит к следующей строке `person_order` и повторяет то же самое.

По сути это работает как вложенный цикл (Nested Loop). Без подходящих индексов сложность будет $O(N \times M)$, поэтому в реальных проектах на больших объемах данных обычно используют `JOIN`.

---

## 5. Экранирование одинарных кавычек

В ANSI SQL строки пишутся в одинарных кавычках `'...'`.  
Если внутри текста нужна сама одинарная кавычка, ее экранируют удвоением:

```sql
SELECT 'I''m learning PostgreSQL'; 
-- Выведет: I'm learning PostgreSQL
```

В задании ex04 для формата `',gender:''female'''` используется конкатенация:
```sql
',gender:''' || gender || ''''
-- 1-я кавычка: начало строки
-- 2-я и 3-я кавычки: превращаются в одну одинарную кавычку '
-- 4-я кавычка: конец строки
```

---

## 6. Каталог решений Day 00

| Задание | Файл | Что проверяется |
|:---:|:---|:---|
| **ex00** | [day00_ex00.sql](../day00/day00_ex00.sql) | Базовый `SELECT`, фильтрация строк по равенству в `WHERE` |
| **ex01** | [day00_ex01.sql](../day00/day00_ex01.sql) | Несколько условий через `AND`, сортировка `ORDER BY ... ASC` |
| **ex02** | [day00_ex02.sql](../day00/day00_ex02.sql) | Сравнение `>=` / `<=` и оператора `BETWEEN` |
| **ex03** | [day00_ex03.sql](../day00/day00_ex03.sql) | Устранение дублей через `DISTINCT`, условие `OR`, сортировка `DESC` |
| **ex04** | [day00_ex04.sql](../day00/day00_ex04.sql) | Склейка строк через `||` / `concat()`, экранирование кавычек `''` |
| **ex05** | [day00_ex05.sql](../day00/day00_ex05.sql) | Скалярный подзапрос в `SELECT` без `JOIN` и `IN` |
| **ex06** | [day00_ex06.sql](../day00/day00_ex06.sql) | Условное поле через `CASE WHEN ... THEN ... ELSE ... END` |
| **ex07** | [day00_ex07.sql](../day00/day00_ex07.sql) | Разбивка на возрастные группы через `CASE WHEN` |
| **ex08** | [day00_ex08.sql](../day00/day00_ex08.sql) | Проверка четности идентификатора (`id % 2 = 0`) |
| **ex09** | [day00_ex09.sql](../day00/day00_ex09.sql) | Подзапросы в секции `FROM` (производные таблицы) |
