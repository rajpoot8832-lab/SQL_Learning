CREATE TABLE company_db.orders(
order_id			INT PRIMARY KEY,
customer_id			INT,
order_date			DATE NOT NULL,
sales				INT
);

INSERT INTO company_db.orders values
(1001, 1, '2021-01-11', 35),
(1002, 2, '2021-04-05', 15),
(1003, 3, '2021-06-18', 20),
(1004, 6, '2021-08-31', 10);

SELECT*
FROM company_db.orders