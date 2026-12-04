---SESSION №1
BEGIN ISOLATION LEVEL READ COMMITTED; ---открываем транзакцию на уровне изоляции READ COMMITTED
UPDATE pizzeria SET rating = 3 WHERE id = 1; ---блокируем строку с id = 1
UPDATE pizzeria SET rating = 3.2 WHERE id = 2; ---пытаемся обновить строку с id = 2 (виснем в ожидании S2)
COMMIT; ---подтверждаем изменения

---SESSION №2
BEGIN ISOLATION LEVEL READ COMMITTED; ---открываем транзакцию на уровне изоляции READ COMMITTED
UPDATE pizzeria SET rating = 3.2 WHERE id = 2; ---блокируем строку с id = 2
UPDATE pizzeria SET rating = 3 WHERE id = 1; ---пытаемся обновить строку с id = 1 (ловим deadlock detected)
COMMIT; ---завершаем транзакцию (откат после ошибки)