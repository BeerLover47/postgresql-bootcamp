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

* `day00/` — решения задач первого дня (базовый синтаксис, фильтрация, подзапросы).
* `day01/` — решения задач второго дня (множества UNION, EXCEPT, INTERSECT, JOIN, subqueries).
* `docs/setup.md` — как быстро настроить PostgreSQL в WSL2, сделать беспарольный вход и подключить базу к VS Code.
* `docs/day00_basics.md` — заметки по первому дню: схема пиццерии, порядок выполнения SELECT, трёхзначная логика с NULL.
* `docs/day01_retrieving_data.md` — заметки по второму дню: реляционные операции над множествами, INNER/CROSS/NATURAL JOIN, NOT IN vs NOT EXISTS.

---

## План курса и прогресс

| День | Тема | Что изучается | Статус | Код |
|:---:|:---|:---|:---:|:---:|
| **Day 00** | Basics | Схема данных, фильтрация WHERE, скалярные подзапросы, CASE | ✅ Завершён (10/10) | [day00/](./day00/) |
| **Day 01** | Retrieving data | Объединения множеств (UNION, EXCEPT, INTERSECT), простые JOIN | ✅ Завершён (11/11) | [day01/](./day01/) |
| **Day 02** | Deep dive into JOINs | Все виды JOIN (INNER, LEFT, FULL), Anti-Join, CTE, Self-Join, COALESCE | ✅ Завершён (11/11) | [day02/](./day02/) · [Конспект](./docs/day02_deep_dive_into_joins.md) |
| **Day 03** | DML | Изменение данных: INSERT, UPDATE, DELETE, последовательности | Ожидает | — |
| **Day 04** | Snapshots | Представления (VIEW) и материализованные представления | Ожидает | — |
| **Team 01** | Salesman problem | Задача коммивояжера, рекурсивные CTE (WITH RECURSIVE) | Ожидает | — |
| **Day 05** | Database index | Индексы (B-Tree, GiST), анализ планов запросов (EXPLAIN ANALYZE) | Ожидает | — |
| **Day 06** | Integrating features | Нормализация (1NF–3NF), внешние ключи и каскадные удаления | Ожидает | — |
| **Day 07** | OLAP | Аналитические запросы, оконные функции, GROUPING SETS, ROLLUP | Ожидает | — |
| **Day 08** | Isolation levels | Транзакции (ACID), уровни изоляции, блокировки и дедлоки | Ожидает | — |
| **Day 09** | Functions and procs | Язык PL/pgSQL, свои функции, хранимые процедуры и триггеры | Ожидает | — |
| **Team 02** | Warehouse fundamentals | Основы DWH, схемы звезда/снежинка, витрины данных | Ожидает | — |
