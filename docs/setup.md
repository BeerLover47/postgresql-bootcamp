# 🐘 Настройка PostgreSQL 16 в WSL2 (Ubuntu 24.04)

> **Автор:** Vladislav ([@BeerLover47](https://github.com/BeerLover47))  
> **Окружение:** Windows 11 + WSL2 (Ubuntu 24.04 LTS), PostgreSQL 16.15, `psql`

Здесь я записал шаги по быстрой настройке рабочего окружения для прохождения интенсива по SQL: от установки самого сервера баз данных до настройки беспарольного доступа и подключения из VS Code.

---

## 1. Установка PostgreSQL 16

В Ubuntu 24.04 в стандартных репозиториях по умолчанию идет 16-я версия PostgreSQL:

```bash
sudo apt update
sudo apt install -y postgresql postgresql-contrib
```

---

## 2. Управление службой в WSL2

В подсистеме WSL2 фоновые сервисы могут управляться либо через `service`, либо напрямую через утилиту управления кластером PostgreSQL `pg_ctlcluster`:

```bash
# Проверить статус кластера:
pg_lsclusters

# Запуск службы:
sudo service postgresql start
# или:
sudo pg_ctlcluster 16 main start

# Остановка:
sudo service postgresql stop

# Перезапуск:
sudo service postgresql restart
```

---

## 3. Настройка беспарольного доступа (Peer Authentication)

По умолчанию PostgreSQL использует сокетную `peer`-аутентификацию: системный пользователь Linux автоматически сопоставляется с одноименной ролью в БД.

Чтобы входить в базу без `sudo` и без постоянного ввода паролей:

```bash
# Создаем суперпользователя с именем текущего пользователя Linux (dev):
sudo -u postgres createuser -s dev

# Задаем пароль для dev (нужен для внешних TCP-подключений, например из VS Code или DBeaver):
sudo -u postgres psql -c "ALTER USER dev WITH PASSWORD 'dev';"

# Задаем пароль для пользователя postgres:
sudo -u postgres psql -c "ALTER USER postgres PASSWORD 'postgres';"
```

Теперь в консоль `psql` можно заходить мгновенно:
```bash
psql -d postgres
```

---

## 4. Инициализация базы данных и схемы `model.sql`

```bash
# Создаем рабочую базу данных school21:
createdb school21

# Накатываем структуру таблиц и тестовые данные:
psql -d school21 -f /home/dev/school21/SQLB1_Basics_ID_574086-1/materials/model.sql

# Проверяем список таблиц:
psql -d school21 -c "\dt"
```

В выводе должны появиться 5 основных таблиц:
* `person`
* `pizzeria`
* `menu`
* `person_visits`
* `person_order`

---

## 5. Подключение из редактора (VS Code)

Для удобной работы прямо из VS Code:
1. Ставим расширение **Database Client** или **SQLTools** + **PostgreSQL Driver**.
2. Создаем подключение со следующими параметрами:
   - **Host:** `127.0.0.1` (или `localhost`)
   - **Port:** `5432`
   - **User:** `dev`
   - **Password:** `dev`
   - **Database:** `school21`
3. Выполнять запросы из `.sql` файлов можно сочетанием клавиш `Ctrl + Enter` (или кнопкой `Run Query` над блоком кода).

---

## 6. Шпаргалка по CLI `psql`

```bash
# Подключение к базе данных:
psql -d school21

# Метакоманды внутри psql:
\dt                 # Список всех таблиц
\d <имя_таблицы>    # Детальная структура таблицы, типы данных, ограничения
\l                  # Список всех баз данных
\du                 # Список пользователей и их права
\timing on          # Включить замер времени выполнения каждого запроса
\x                  # Включить/выключить расширенный (вертикальный) вывод строк
\q                  # Выход из консоли

# Запуск скрипта из командной строки:
psql -d school21 -f path/to/query.sql
```

