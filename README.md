# PostgreSQL Bootcamp & Practical Notes

<p align="center">
  <a href="#"><img src="https://img.shields.io/badge/PostgreSQL-16-1E232A?style=for-the-badge&logo=postgresql&logoColor=4169E1&labelColor=161B22" alt="PostgreSQL"/></a>
  <a href="#"><img src="https://img.shields.io/badge/SQL-ANSI_Standard-1E232A?style=for-the-badge&logo=sqlite&logoColor=00599C&labelColor=161B22" alt="SQL"/></a>
  <a href="#"><img src="https://img.shields.io/badge/Ubuntu-24.04_LTS-1E232A?style=for-the-badge&logo=ubuntu&logoColor=E95420&labelColor=161B22" alt="Ubuntu"/></a>
  <a href="#"><img src="https://img.shields.io/badge/Database_Design-Relational_Model-00873E?style=for-the-badge&labelColor=161B22" alt="Database Design"/></a>
</p>

Сборник практических задач и личных шпаргалок по PostgreSQL 16 (WSL2 / Ubuntu 24.04).  
Здесь лежат готовые `.sql` скрипты по модулям, [инструкция по настройке окружения](./docs/setup.md), исходный дамп схемы [`materials/model.sql`](./materials/model.sql) и короткие заметки по теории, чтобы быстро освежать детали в памяти.

* **Автор:** Vladislav ([@BeerLover47](https://github.com/BeerLover47))

---

## Пройденные модули

| Модуль | Тема | Что разбиралось | Задачи | Файлы |
|:---:|:---|:---|:---:|:---:|
| **Day 00** | Basics | Схема данных, фильтрация `WHERE`, скалярные подзапросы, `CASE` | 10/10 | [day00/](./day00/) · [Конспект](./docs/day00_basics.md) |
| **Day 01** | Retrieving data | Операции над множествами (`UNION`, `EXCEPT`, `INTERSECT`), базовые `JOIN` | 11/11 | [day01/](./day01/) · [Конспект](./docs/day01_retrieving_data.md) |
| **Day 02** | JOINs & CTE | `INNER`/`LEFT`/`FULL JOIN`, Anti-Join, CTE, Self-Join, `COALESCE` | 11/11 | [day02/](./day02/) · [Конспект](./docs/day02_joins.md) |
| **Day 03** | DML | Изменение данных: `INSERT`, `UPDATE`, `DELETE`, `generate_series` | 14/14 | [day03/](./day03/) · [Конспект](./docs/day03_dml.md) |
| **Day 04** | Snapshots | Представления (`VIEW`), материализованные представления, `REFRESH` | 9/9 | [day04/](./day04/) · [Конспект](./docs/day04_snapshots.md) |
| **Team 00** | Salesman problem | Задача коммивояжёра, обход графов через `WITH RECURSIVE` | 2/2 | [team00/](./team00/) · [Конспект](./docs/team00_tsp_recursion.md) |
| **Day 05** | Database index | Индексы B-Tree (обычные, функциональные, составные, частичные), `EXPLAIN ANALYZE` | 7/7 | [day05/](./day05/) · [Конспект](./docs/day05_indexes.md) |
| **Day 06** | Integrating features | Таблица скидок, ограничения (`CHECK`, `DEFAULT`), `SEQUENCE`, `COMMENT ON` | 7/7 | [day06/](./day06/) · [Конспект](./docs/day06_integration.md) |
| **Day 07** | OLAP | Агрегатные функции (`COUNT`, `AVG`, `MIN`, `MAX`), `GROUP BY`, `HAVING`, метрики | 10/10 | [day07/](./day07/) · [Конспект](./docs/day07_olap.md) |
| **Day 08** | Isolation levels | Транзакции, уровни изоляции, аномалии, блокировки и дедлоки (+ скрины `psql`) | 8/8 | [day08/](./day08/) · [Конспект](./docs/day08_isolation_levels.md) |

---

## Быстрый старт

1. Развернуть PostgreSQL 16 и настроить доступ можно по заметке [`docs/setup.md`](./docs/setup.md).
2. Базовая учебная схема пиццерии накатывается из [`materials/model.sql`](./materials/model.sql):
   ```bash
   psql -U dev -d school21 -f materials/model.sql
   ```
