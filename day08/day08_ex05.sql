---SESSION №1
BEGIN ISOLATION LEVEL READ COMMITTED; ---открываем транзакцию на уровне изоляции READ COMMITTED
SELECT SUM(rating) FROM pizzeria; ---считаем сумму рейтингов до вставки в S2
SELECT SUM(rating) FROM pizzeria; ---считаем сумму рейтингов после вставки и коммита в S2 (видим фантомную строку)
COMMIT; ---подтверждаем изменения
SELECT SUM(rating) FROM pizzeria; ---проверяем сумму рейтингов после завершения транзакции

---SESSION №2
BEGIN ISOLATION LEVEL READ COMMITTED; ---открываем транзакцию на уровне изоляции READ COMMITTED
INSERT INTO pizzeria (id, name, rating)
VALUES (10, 'Kazan Pizza', 5); ---вставляем новую пиццерию Kazan Pizza
COMMIT; ---подтверждаем изменения
SELECT SUM(rating) FROM pizzeria; ---проверяем сумму рейтингов после подтверждения изменений