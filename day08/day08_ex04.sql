---SESSION №1
BEGIN ISOLATION LEVEL SERIALIZABLE;---открываем транзакцию на уровне изоляции SERIALIZABLE
SELECT * FROM pizzeria;---выводим таблицу до изменений со стороны S2
SELECT * FROM pizzeria;---выводим таблицу после изменений со стороны S2
COMMIT;---подтверждаем изменения
SELECT * FROM pizzeria;---проверяем таблицу после подтверждения изменений

---SESSION №2
BEGIN ISOLATION LEVEL SERIALIZABLE;---открываем транзакцию на уровне изоляции SERIALIZABLE
UPDATE pizzeria SET rating = 3.0 WHERE name = 'Pizza Hut';---обновляем рейтинг пиццерии
COMMIT;---подтверждаем изменения
SELECT * FROM pizzeria;---проверяем таблицу после подтверждения изменений