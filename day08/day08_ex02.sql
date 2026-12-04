---SESSION №1
BEGIN ISOLATION LEVEL REPEATABLE READ; ---стартуем транзакцию s1
SELECT * FROM pizzeria;---проверяем таблицу до обновления в s1
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';---обновляем данные рейтинга для пиццерии Pizza Hut на 4
COMMIT; ---Приминяем изменения в s1
SELECT * FROM pizzeria;---выводим таблицу после изменения


---SESSION №2
BEGIN ISOLATION LEVEL REPEATABLE READ; ---стартуем транзакцию s2
SELECT * FROM pizzeria; ---проверяем данные до обновления в s2
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';---обновляем данные рейтинга для пиццерии Pizza Hut на 3.6
COMMIT;---принимаем изменения в s2
SELECT * FROM pizzeria;---выводим таблицу после изменения