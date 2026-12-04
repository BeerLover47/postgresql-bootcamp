# PostgreSQL Bootcamp & Practical Database Engineering

<p align="center">
  <a href="#"><img src="https://img.shields.io/badge/PostgreSQL-16.15-1E232A?style=for-the-badge&logo=postgresql&logoColor=4169E1&labelColor=161B22" alt="PostgreSQL"/></a>
  <a href="#"><img src="https://img.shields.io/badge/SQL-ANSI_Standard-1E232A?style=for-the-badge&logo=sqlite&logoColor=00599C&labelColor=161B22" alt="SQL"/></a>
  <a href="#"><img src="https://img.shields.io/badge/PL%2FpgSQL-Procedural-1E232A?style=for-the-badge&logoColor=4169E1&labelColor=161B22" alt="PL/pgSQL"/></a>
  <a href="#"><img src="https://img.shields.io/badge/Ubuntu-24.04_LTS-1E232A?style=for-the-badge&logo=ubuntu&logoColor=E95420&labelColor=161B22" alt="Ubuntu"/></a>
  <a href="#"><img src="https://img.shields.io/badge/Database_Design-Relational_Model-00873E?style=for-the-badge&labelColor=161B22" alt="Database Design"/></a>
</p>

Практический репозиторий с решением инженерных задач, проектированием схемы данных, оптимизацией запросов и глубокими конспектами по PostgreSQL и реляционным СУБД.

Все задачи делаю на PostgreSQL 16 в WSL2 на Ubuntu 24.04. Сюда складываю готовые `.sql` файлы по дням, инструкцию по настройке базы и короткие заметки по теории, чтобы быстро освежать детали в памяти.

* **Автор:** Vladislav ([@BeerLover47](https://github.com/BeerLover47))

---

## Структура репозитория

* `day00/` — решения модуля **Day 00** (Basics: схема данных, фильтрация WHERE, скалярные подзапросы, CASE).
* `day01/` — решения модуля **Day 01** (Retrieving Data: множества UNION, EXCEPT, INTERSECT, базовые JOIN).
* `day02/` — решения модуля **Day 02** (JOINs: все виды соединений, CTE, Self-Join, COALESCE).
* `day03/` — решения модуля **Day 03** (DML: вставка INSERT, обновление UPDATE, удаление DELETE, generate_series).
* `day04/` — решения модуля **Day 04** (Snapshots: представления VIEW, материализованные представления MATERIALIZED VIEW, REFRESH).
* `team00/` — решения командного проекта **Team 00** (Salesman Problem: рекурсивные CTE WITH RECURSIVE, моделирование графов).
* `day05/` — решения модуля **Day 05** (Database Index: B-Tree индексы, EXPLAIN ANALYZE, функциональные, составные и частичные индексы).
* `day06/` — решения модуля **Day 06** (Integrating Features: проектирование таблицы скидок, внешние ключи, CHECK, SEQUENCE).
* `day07/` — решения модуля **Day 07** (OLAP: агрегатные функции COUNT/AVG/MIN/MAX, GROUP BY, HAVING, приведение типов).
* `day08/` — решения модуля **Day 08** (Isolation levels: транзакции, уровни изоляции, аномалии, дедлоки + скрины `psql`).
* `docs/setup.md` — руководство по настройке окружения: PostgreSQL 16 в WSL2, беспарольный доступ `psql` и интеграция с VS Code.
* `docs/day00_basics.md` — конспект по **Day 00**: сквозная схема пиццерии, физический порядок выполнения SELECT, трёхзначная логика (3VL).
* `docs/day01_retrieving_data.md` — конспект по **Day 01**: операции над множествами, CROSS/INNER/NATURAL JOIN, оптимизация NOT IN vs NOT EXISTS.
* `docs/day02_joins.md` — конспект по **Day 02**: виды соединений, поиск пропусков через Anti-Join и generate_series, FULL JOIN, CTE и Self-Join.
* `docs/day03_dml.md` — конспект по **Day 03**: синтаксис INSERT/UPDATE/DELETE, генерация рядов данных, порядок удаления и целостность FK.
* `docs/day04_snapshots.md` — конспект по **Day 04**: VIEW vs MATERIALIZED VIEW, их обновление, симметрическая разность и генерация дат.
* `docs/team00_tsp_recursion.md` — конспект по **Team 00**: рекурсивные запросы WITH RECURSIVE, обход графов, паттерн двух CTE и прикладное применение в DevOps.
* `docs/day05_indexes.md` — конспект по **Day 05**: B-Tree индексы, чтение планов EXPLAIN ANALYZE, Index Scan vs Seq Scan.
* `docs/day06_integration.md` — конспект по **Day 06**: интеграция новой таблицы скидок, ограничения CHECK, ROW_NUMBER и SEQUENCE.
* `docs/day07_olap.md` — конспект по **Day 07**: агрегатные функции, фильтрация групп HAVING, объединение статистики и явное приведение типов.
* `docs/day08_isolation_levels.md` — конспект по **Day 08**: транзакции, уровни изоляции (Read Committed, Repeatable Read, Serializable) и разбор дедлоков.

---

## План курса и прогресс

| День | Тема | Что изучается | Статус | Код |
|:---:|:---|:---|:---:|:---:|
| **Day 00** | Basics | Схема данных, фильтрация WHERE, скалярные подзапросы, CASE | ✅ Завершён (10/10) | [day00/](./day00/) |
| **Day 01** | Retrieving data | Объединения множеств (UNION, EXCEPT, INTERSECT), простые JOIN | ✅ Завершён (11/11) | [day01/](./day01/) |
| **Day 02** | JOINs & CTE | Все виды JOIN (INNER, LEFT, FULL), Anti-Join, CTE, Self-Join, COALESCE | ✅ Завершён (11/11) | [day02/](./day02/) · [Конспект](./docs/day02_joins.md) |
| **Day 03** | DML | Изменение данных: INSERT, UPDATE, DELETE, последовательности | ✅ Завершён (14/14) | [day03/](./day03/) · [Конспект](./docs/day03_dml.md) |
| **Day 04** | Snapshots | Представления (VIEW) и материализованные представления | ✅ Завершён (9/9) | [day04/](./day04/) · [Конспект](./docs/day04_snapshots.md) |
| **Team 00** | Salesman problem | Задача коммивояжера, рекурсивные CTE (WITH RECURSIVE) | ✅ Завершён (2/2) | [team00/](./team00/) · [Конспект](./docs/team00_tsp_recursion.md) |
| **Day 05** | Database index | B-Tree индексы, функциональные, составные и частичные индексы, EXPLAIN ANALYZE | ✅ Завершён (7/7) | [day05/](./day05/) · [Конспект](./docs/day05_indexes.md) |
| **Day 06** | Integrating features | Внедрение таблицы скидок, целостность (CHECK, DEFAULT), SEQUENCE, COMMENT ON | ✅ Завершён (7/7) | [day06/](./day06/) · [Конспект](./docs/day06_integration.md) |
| **Day 07** | OLAP | Агрегатные функции (COUNT, AVG, MIN, MAX), GROUP BY, фильтрация HAVING, метрики | ✅ Завершён (10/10) | [day07/](./day07/) · [Конспект](./docs/day07_olap.md) |
| **Day 08** | Isolation levels | Транзакции (ACID), уровни изоляции, блокировки и дедлоки | ✅ Завершён (8/8) | [day08/](./day08/) · [Конспект](./docs/day08_isolation_levels.md) |
| **Day 09** | Functions and procs | Язык PL/pgSQL, свои функции, хранимые процедуры и триггеры | Пропущен (фокус на Python/Backend) | — |
| **Team 01** | Warehouse fundamentals | Основы DWH, схемы звезда/снежинка, витрины данных | Пропущен (командный DWH) | — |
