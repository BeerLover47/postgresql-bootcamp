---Session №1
BEGIN; --- начало транзакции
UPDATE pizzeria SET rating = 5 WHERE name = 'Pizza Hut'; ---изменение рейтинга пиццерии
SELECT * FROM pizzeria; ---вывод всей таблицы для проверки изменений, но оно виодно только в этой транзакции
COMMIT; --- применение изменений

---SESSION №2
SELECT * FROM pizzeria; --- вывод таблицы до изменений
SELECT * FROM pizzeria; --- вывод после изменений, видно изменение на последней строке