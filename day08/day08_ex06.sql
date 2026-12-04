---SESSION №1
BEGIN ISOLATION LEVEL REPEATABLE READ; ---открываем транзакцию на уровне изоляции REPEATABLE READ
SELECT SUM(rating) FROM pizzeria; ---считаем сумму рейтингов до вставки в S2
SELECT SUM(rating) FROM pizzeria; ---считаем сумму рейтингов после вставки и коммита в S2 (фантом не виден)
COMMIT; ---подтверждаем изменения
SELECT SUM(rating) FROM pizzeria; ---проверяем сумму рейтингов после завершения транзакции

---SESSION №2
BEGIN ISOLATION LEVEL REPEATABLE READ; ---открываем транзакцию на уровне изоляции REPEATABLE READ
INSERT INTO pizzeria (id, name, rating)
VALUES (11, 'Kazan Pizza 2', 4); ---вставляем новую пиццерию Kazan Pizza 2
COMMIT; ---подтверждаем изменения
SELECT SUM(rating) FROM pizzeria; ---проверяем сумму рейтингов после подтверждения изменений