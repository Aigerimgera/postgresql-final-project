BEGIN;
INSERT INTO customers (full_name, email) VALUES ('Test User', 'test@test.ru');
SELECT * FROM customers WHERE email = 'test@test.ru';
ROLLBACK;
SELECT * FROM customers WHERE email = 'test@test.ru';

BEGIN;
UPDATE customers SET phone='+79999999999' WHERE email='anna@mail.ru';
COMMIT;
SELECT full_name, phone FROM customers WHERE email='anna@mail.ru';

-- Проверка CHECK
-- INSERT INTO movies (title, duration_min) VALUES ('Bad Movie', -10);

-- Проверка FOREIGN KEY
-- INSERT INTO tickets (session_id, customer_id, seat_number, price) VALUES (9999, 1, 1, 500);