PRAGMA foreign_keys = ON;
CREATE TABLE orders(id INTEGER PRIMARY KEY, region TEXT NOT NULL);
CREATE TABLE charges(id INTEGER PRIMARY KEY, order_id INTEGER REFERENCES orders, cents INTEGER, status TEXT);
CREATE TABLE refunds(id INTEGER PRIMARY KEY, order_id INTEGER REFERENCES orders, cents INTEGER);
INSERT INTO orders VALUES (1,'South'),(2,'South'),(3,'North'),(4,'North');
INSERT INTO charges VALUES
 (10,1,6000,'paid'),(11,1,6000,'paid'),(12,1,500,'failed'),
 (13,2,3000,'paid'),(14,3,2500,'paid');
INSERT INTO refunds VALUES (20,1,1000),(21,1,500),(22,3,2500);
