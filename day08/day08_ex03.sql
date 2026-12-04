---SESSION №1
BEGIN ISOLATION LEVEL READ COMMITTED; ---открываем транзакцию на уровне изоляции Read Committed
SELECT * FROM pizzeria; ---выводим таблицу до изменений со стороны S2
SELECT * FROM pizzeria; ---выводим таблицу после изменений со стороны S2
COMMIT; ---подтверждаем изменения
SELECT * FROM pizzeria; ---проверяем таблицу после подтверждения изменений

---SESSION №2
BEGIN ISOLATION LEVEL READ COMMITTED; ---открываем транзакцию на уровне изоляции Read Committed
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut'; ---обновляем рейтинг пиццерии
COMMIT;---подтверждаем изменения
SELECT * FROM pizzeria;---проверяем таблицу после подтверждения изменений