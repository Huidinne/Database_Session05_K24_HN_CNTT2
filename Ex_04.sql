USE exercise;
ALTER TABLE Product
ADD COLUMN sold_quantity INT NOT NULL DEFAULT 0;
UPDATE Product SET sold_quantity = 120 WHERE product_id = 1;
UPDATE Product SET sold_quantity = 350 WHERE product_id = 2;
UPDATE Product SET sold_quantity = 200 WHERE product_id = 3;
UPDATE Product SET sold_quantity = 80  WHERE product_id = 4;
UPDATE Product SET sold_quantity = 150 WHERE product_id = 5;
SELECT *
FROM Product
ORDER BY sold_quantity DESC
LIMIT 10;
SELECT *
FROM Product
ORDER BY sold_quantity DESC
LIMIT 5 OFFSET 10;
SELECT *
FROM Product
WHERE price < 2000000
ORDER BY sold_quantity DESC;
