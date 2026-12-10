USE inventory_db;

SELECT product_id, product_name, price
FROM Product
WHERE price > 50;

SELECT product_id, product_name, price
FROM Product
ORDER BY price DESC;

SELECT COUNT(*)             AS total_products,
       SUM(price)           AS total_price,
       ROUND(AVG(price), 2) AS average_price,
       MIN(price)           AS minimum_price,
       MAX(price)           AS maximum_price
FROM Product;

SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM Category c
LEFT JOIN Product p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name;

SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM Category c
JOIN Product p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
HAVING COUNT(p.product_id) > 3;

SELECT p.product_id, p.product_name, c.category_name, p.price
FROM Product p
INNER JOIN Category c ON c.category_id = p.category_id;

INSERT INTO Product (product_name, category_id, price, stock_quantity)
VALUES ('Surge Protector 6-Socket', 6, 15.00, 25);
SELECT * FROM Product WHERE product_name = 'Surge Protector 6-Socket';

UPDATE Product
SET price = 17.50
WHERE product_name = 'Surge Protector 6-Socket';
SELECT product_name, price FROM Product WHERE product_name = 'Surge Protector 6-Socket';

DELETE FROM Product
WHERE product_name = 'Surge Protector 6-Socket';
SELECT COUNT(*) AS products_left FROM Product;
