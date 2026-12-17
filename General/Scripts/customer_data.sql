-- Create Database (Run once if needed)


USE Sales_DB;


-- Create Table
CREATE TABLE customer_data (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    country VARCHAR(50),
    score INT
);


-- Insert Sample Data
INSERT INTO customer_data (customer_id, customer_name, country, score)
VALUES
(1, 'John Smith', 'USA', 85),
(2, 'Emma Johnson', 'USA', 92),
(3, 'Michael Brown', 'USA', 78),
(4, 'Oliver Wilson', 'UK', 88),
(5, 'Sophia Taylor', 'UK', 95),
(6, 'Harry Davies', 'UK', 67),
(7, 'Lukas Müller', 'Germany', 90),
(8, 'Anna Schmidt', 'Germany', 73),
(9, 'Leon Fischer', 'Germany', 81),
(10, 'Mia Weber', 'Germany', 99);
