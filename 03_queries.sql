-- Запрос 1
SELECT ticket_id, price FROM tickets WHERE price BETWEEN 300 AND 600 ORDER BY price DESC LIMIT 5;
-- Запрос 2
SELECT DISTINCT title FROM movies WHERE title ILIKE '%a%' AND genre IN ('Sci-Fi', 'Drama');
-- Запрос 3
SELECT title, CASE WHEN description IS NULL THEN 'No description' ELSE 'Has description' END AS status_fill FROM movies WHERE description IS NULL;
-- Запрос 4
SELECT t.ticket_id, c.full_name AS customer, m.title AS movie, t.price FROM tickets t INNER JOIN customers c ON t.customer_id=c.customer_id INNER JOIN sessions s ON t.session_id=s.session_id INNER JOIN movies m ON s.movie_id=m.movie_id LIMIT 10;
-- Запрос 5
SELECT c.customer_id, c.full_name FROM customers c LEFT JOIN tickets t ON c.customer_id=t.customer_id WHERE t.ticket_id IS NULL;
-- Запрос 6
SELECT c.full_name, COUNT(t.ticket_id) AS tickets_bought, SUM(t.price) AS total_spent, AVG(t.price) AS avg_price FROM customers c LEFT JOIN tickets t ON c.customer_id=t.customer_id GROUP BY c.full_name ORDER BY total_spent DESC;
-- Запрос 7
SELECT c.full_name, COUNT(t.ticket_id) AS cnt FROM customers c INNER JOIN tickets t ON c.customer_id=t.customer_id GROUP BY c.full_name HAVING COUNT(t.ticket_id) >= 3;
-- Запрос 8
SELECT ticket_id, price FROM tickets WHERE price > (SELECT AVG(price) FROM tickets);
-- Запрос 9
WITH genre_revenue AS (SELECT m.genre, SUM(t.price) AS revenue, COUNT(t.ticket_id) AS tickets_sold FROM movies m INNER JOIN sessions s ON m.movie_id=s.movie_id INNER JOIN tickets t ON s.session_id=t.session_id WHERE t.status = 'paid' GROUP BY m.genre) SELECT genre, revenue, tickets_sold FROM genre_revenue ORDER BY revenue DESC;
-- Запрос 10
SELECT genre, title, duration_min, ROW_NUMBER() OVER (PARTITION BY genre ORDER BY duration_min DESC) AS rn FROM movies ORDER BY genre, rn;