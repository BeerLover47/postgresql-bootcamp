# 🐘 Руководство: Установка и настройка PostgreSQL 16 в WSL2 (Ubuntu 24.04)

Полный справочник по настройке локального окружения баз данных для проектов School 21 (SQL Bootcamp).

---

## 1. Установка PostgreSQL

В Ubuntu 24.04 (Noble) стандартным пакетом репозитория является **PostgreSQL 16**.

```bash
# Обновление списков пакетов и установка сервера и утилит
sudo apt update
sudo apt install -y postgresql postgresql-contrib
```

---

## 2. Управление службой PostgreSQL в WSL2

Поскольку WSL2 часто запускается без `systemd` (или если systemd выключен), управление осуществляется через утилиту `service` или кластерный менеджер `pg_ctlcluster`:

```bash
# Проверить статус кластера:
pg_lsclusters

# Запуск службы:
sudo service postgresql start
# или
sudo pg_ctlcluster 16 main start

# Остановка службы:
sudo service postgresql stop

# Перезапуск службы:
sudo service postgresql restart
```

---

## 3. Настройка пользователя и беспарольного доступа

По умолчанию в PostgreSQL включена аутентификация `peer` для локального Unix-сокета: СУБД сопоставляет системного пользователя Linux с ролью в БД.

### Создание роли для вашего пользователя Linux (`dev`):
```bash
# Создание роли-суперпользователя с именем текущего пользователя Linux:
sudo -u postgres createuser -s dev

# Установка пароля для роли dev (требуется для подключений через TCP / 127.0.0.1):
sudo -u postgres psql -c "ALTER USER dev WITH PASSWORD 'dev';"

# Задание пароля для дефолтного пользователя postgres:
sudo -u postgres psql -c "ALTER USER postgres PASSWORD 'postgres';"
```

Теперь вы можете заходить в консоль `psql` напрямую без `sudo` и без ввода пароля:
```bash
psql -d postgres
```

---

## 4. Создание базы данных и накатывание `model.sql`

```bash
# Создаем рабочую базу данных school21:
createdb school21

# Накатываем структуру и тестовые данные из файла model.sql:
psql -d school21 -f /home/dev/school21/SQLB1_Basics_ID_574086-1/materials/model.sql

# Проверяем наличие всех таблиц:
psql -d school21 -c "\dt"
```

Должны отображаться 5 таблиц:
- `person`
- `pizzeria`
- `menu`
- `person_visits`
- `person_order`

---

## 5. Подключение через VS Code (Database Client / SQLTools)

Для визуализации и автодополнения в VS Code:

1. Установите расширение **Database Client** (cweijan) или **SQLTools** + **PostgreSQL Driver**.
2. Создайте новое подключение к PostgreSQL со следующими параметрами:
   - **Host:** `127.0.0.1` (или `localhost`)
   - **Port:** `5432`
   - **User:** `dev`
   - **Password:** `dev`
   - **Database:** `school21`
3. Нажмите **Connect** / **Save**.

### Выполнение запросов:
- Откройте любой `.sql` файл.
- Нажмите кнопку **Run Query** над запросом или сочетание клавиш **Alt + R** / **Ctrl + Enter** (в зависимости от настроек).
- Результаты запроса отображаются в табличном виде прямо в редакторе.

---

## 6. Шпаргалка по CLI `psql`

```bash
# Подключение к базе
psql -d school21

# Полезные метакоманды внутри psql:
\dt                 # Список всех таблиц
\d <table_name>     # Структура таблицы, типы колонок, ключи
\l                  # Список всех баз данных
\du                 # Список пользователей и их ролей
\timing on          # Включение замера времени выполнения запросов
\x                  # Переключение расширенного вывода (по колонкам)
\q                  # Выход из psql

# Запуск скрипта из командной строки:
psql -d school21 -f path/to/script.sql
```

