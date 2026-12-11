CREATE TABLE tickets (ticket_id SERIAL PRIMARY KEY, session_id INTEGER, customer_id INTEGER, seat_number INTEGER, price NUMERIC, status VARCHAR(20));
INSERT INTO tickets (session_id, customer_id, seat_number, price, status) SELECT (i % 15) + 1, (i % 6) + 1, (i % 50) + 1, 500.00, 'paid' FROM generate_series(1, 10000) AS i;
ANALYZE tickets;
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM tickets WHERE customer_id = 3;
CREATE INDEX idx_tickets_customer ON tickets(customer_id);
CREATE INDEX idx_tickets_session ON tickets(session_id);
ANALYZE tickets;
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM tickets WHERE customer_id = 3;