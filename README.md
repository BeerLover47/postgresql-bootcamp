# 🗄️ PostgreSQL Bootcamp — School 21

<p align="center">
  <img src="https://img.shields.io/badge/PostgreSQL-16.15-336791?style=for-the-badge&logo=postgresql&logoColor=white" alt="PostgreSQL"/>
  <img src="https://img.shields.io/badge/SQL-ANSI%20Standard-4479A1?style=for-the-badge&logo=sqlite&logoColor=white" alt="SQL"/>
  <img src="https://img.shields.io/badge/PL%2FpgSQL-Procedural-blue?style=for-the-badge" alt="PL/pgSQL"/>
  <img src="https://img.shields.io/badge/Ubuntu-24.04%20LTS-E95420?style=for-the-badge&logo=ubuntu&logoColor=white" alt="Ubuntu"/>
  <img src="https://img.shields.io/badge/School%2021-SQL%20Bootcamp-00A3FF?style=for-the-badge" alt="School 21"/>
</p>

Комплексный практический интенсив по реляционным базам данных, реляционной алгебре, оптимизации сложных SQL-запросов, процедурному программированию на PL/pgSQL и проектированию архитектуры хранилищ данных на базе **PostgreSQL 16**.

---

## 👤 Студент / Разработчик
* **Студент «Школы 21»:** `cecilqua` (`cecilqua@student.21-school.ru`)
* **GitHub:** [BeerLover47](https://github.com/BeerLover47)
* **Стек:** PostgreSQL 16, ANSI SQL, PL/pgSQL, WSL2 (Ubuntu 24.04), `psql`, VS Code

---

## 🧭 Навигация по материалам и конспектам

* **[🛠 Инструкция: развертывание PostgreSQL 16 в WSL2](docs/postgresql_wsl_setup.md)**  
  Пошаговый гайд по установке кластера, управлению службами, беспарольному доступу `peer`, подключению через VS Code Database Client и шпаргалка по CLI `psql`.
* **[📖 Глубокий разбор: SQLB1 (Day 00) — Основы и модель данных](docs/SQLB1_Basics_DeepDive.md)**  
  Анатомический разбор реляционной модели данных (Mermaid ER), логического порядка исполнения запросов, трехзначной логики `NULL`, экранирования строк и механики коррелированных подзапросов.

---

## 🚀 Дорожная карта буткемпа (12 модулей)

| Модуль | Тип | Название темы | Описание / Ключевые концепции | Статус | Код решений |
|:---:|:---:|:---|:---|:---:|:---:|
| **SQLB1** | Индивидуальный | **Basics** (Day 00) | Реляционная модель данных, базовая фильтрация, скалярные подзапросы, CASE | 🟡 В процессе (6/10) | [📂 day00/](./day00/) |
| **SQLB2** | Индивидуальный | **Retrieving data** (Day 01) | Теория множеств, объединения (`UNION`, `EXCEPT`, `INTERSECT`), базовые `JOIN` | ⚪ Ожидает | — |
| **SQLB3** | Индивидуальный | **Retrieving data deep dive** (Day 02) | Глубокое погружение в `JOINs`, `CROSS JOIN`, обработка `NULL` и пропусков | ⚪ Ожидает | — |
| **SQLB4** | Индивидуальный | **DML** (Day 03) | Манипуляция данными: `INSERT`, `UPDATE`, `DELETE`, работа с последовательностями | ⚪ Ожидает | — |
| **SQLB5** | Индивидуальный | **Snapshots** (Day 04) | Виртуальные представления (`VIEW`), материализованные представления (`MATERIALIZED VIEW`) | ⚪ Ожидает | — |
| **SQLB6** | 👥 **Групповой** | **Salesman problem** (Team 01) | Решение задачи коммивояжера на SQL, графы, рекурсивные CTE (`WITH RECURSIVE`) | ⚪ Ожидает | — |
| **SQLB7** | Индивидуальный | **Database index** (Day 05) | Индексация, типы индексов (B-Tree), анализ планов выполнения (`EXPLAIN ANALYZE`) | ⚪ Ожидает | — |
| **SQLB8** | Индивидуальный | **Integrating features** (Day 06) | Нормализация (1NF-3NF), проектирование схемы, внешние ключи, каскадные удаления | ⚪ Ожидает | — |
| **SQLB9** | Индивидуальный | **OLAP** (Day 07) | Аналитические запросы, агрегации, группировки (`GROUP BY`, `HAVING`, `ROLLUP`, `CUBE`) | ⚪ Ожидает | — |
| **SQLB10** | Индивидуальный | **Isolation levels** (Day 08) | Транзакции (`ACID`), уровни изоляции, аномалии параллельного доступа, блокировки | ⚪ Ожидает | — |
| **SQLB11** | Индивидуальный | **Functions and procs** (Day 09) | Процедурный SQL (`PL/pgSQL`), пользовательские функции, процедуры, триггеры | ⚪ Ожидает | — |
| **SQLB12** | 👥 **Групповой** | **Warehouse fundamentals** (Team 02) | Хранилища данных (DWH), схемы «Звезда» / «Снежинка», ETL-процессы | ⚪ Ожидает | — |

---

## 🛠 Ключевые компетенции
- **Реляционное моделирование:** проектирование нормализованных схем (1NF-3NF), первичные и внешние ключи, декларативные ограничения (`CHECK`, `UNIQUE`, `DEFAULT`).
- **Глубокое понимание Query Engine:** логический конвейер выполнения запросов (`FROM -> WHERE -> GROUP BY -> HAVING -> SELECT -> ORDER BY`), предикатное выталкивание, оптимизация подзапросов.
- **Работа с данными высокой сложности:** рекурсивные CTE, аналитические оконные функции, агрегаты `ROLLUP` и `CUBE`.
- **Производительность:** индексация (B-Tree, Hash, GIN), чтение и разбор планов запросов через `EXPLAIN (ANALYZE, BUFFERS)`.
- **Консистентность и транзакции:** уровни изоляции транзакций (`Read Committed`, `Repeatable Read`, `Serializable`), предотвращение аномалий и дедлоков.
- **CLI & DevOps:** профессиональное администрирование через `psql`, работа в Linux/WSL2 окружении.
