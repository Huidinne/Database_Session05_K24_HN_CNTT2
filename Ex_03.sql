USE exercise;
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    order_date DATE NOT NULL,
    status ENUM('pending', 'completed', 'cancelled') NOT NULL
);
INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 3200000, '2024-12-01', 'completed'),
(2, 7800000, '2024-12-05', 'completed'),
(3, 1500000, '2024-12-07', 'pending'),
(1, 9500000, '2024-12-10', 'completed'),
(4, 4200000, '2024-12-12', 'cancelled'),
(2, 12000000, '2024-12-15', 'completed');
SELECT *
FROM orders
WHERE status = 'completed';
SELECT *
FROM orders
WHERE total_amount > 5000000;
SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 5;
SELECT *
FROM orders
WHERE status = 'completed'
ORDER BY total_amount DESC;
