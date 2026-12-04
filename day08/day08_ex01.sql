---SESSION №1
BEGIN; ---открываем транзакцию
SELECT * FROM pizzeria; ---вывод таблица до изменений
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut'; ---обновляем данные для пиццерии
COMMIT; ---принимаем изменения
SELECT * FROM pizzeria; --- проверяем и видим, что изменения потерялись и видно изменения только из сесси 2

---SESSION №2
BEGIN; ---открываем транзакцию
SELECT * FROM pizzeria; ---вывод таблица до изменений
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut'; ---обновляем данные для пиццерии
COMMIT; ---принимаем изменения
SELECT * FROM pizzeria; ---проверяем таблицу на изменения, видим изменения только 2 сессии