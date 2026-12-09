USE inventory_db;

SELECT p.product_id, p.product_name, COALESCE(SUM(d.quantity), 0) AS units_sold
FROM Product p
LEFT JOIN SaleDetail d ON d.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold, p.product_id;

SELECT s.supplier_id, s.supplier_name, COUNT(pu.purchase_id) AS purchases_made
FROM Purchase pu
RIGHT JOIN Supplier s ON s.supplier_id = pu.supplier_id
GROUP BY s.supplier_id, s.supplier_name
ORDER BY s.supplier_id;

SELECT s.sale_id, s.customer_name, s.sale_date,
       p.product_name, c.category_name,
       d.quantity, d.unit_price,
       d.quantity * d.unit_price AS line_total
FROM Sale s
JOIN SaleDetail d ON d.sale_id     = s.sale_id
JOIN Product p    ON p.product_id  = d.product_id
JOIN Category c   ON c.category_id = p.category_id
WHERE s.sale_id = 1;

SELECT su.supplier_name, pu.purchase_id, pu.purchase_date,
       p.product_name, d.quantity, d.unit_cost,
       d.quantity * d.unit_cost AS line_total
FROM Supplier su
JOIN Purchase pu      ON pu.supplier_id = su.supplier_id
JOIN PurchaseDetail d ON d.purchase_id  = pu.purchase_id
JOIN Product p        ON p.product_id   = d.product_id
WHERE su.supplier_id = 1
ORDER BY pu.purchase_date;

SELECT p.product_id, p.product_name, c.category_name, p.stock_quantity
FROM Product p
JOIN Category c ON c.category_id = p.category_id
WHERE p.stock_quantity <= 20
ORDER BY p.stock_quantity;

SELECT p.product_id, p.product_name, SUM(d.quantity) AS units_sold
FROM SaleDetail d
JOIN Product p ON p.product_id = d.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 5;

SELECT product_id, product_name, price
FROM Product
WHERE price > (SELECT AVG(price) FROM Product)
ORDER BY price DESC;

SELECT product_id, product_name, stock_quantity
FROM Product
WHERE product_id NOT IN (SELECT product_id FROM SaleDetail);

SELECT
    (SELECT SUM(quantity * unit_price) FROM SaleDetail)     AS total_sales,
    (SELECT SUM(quantity * unit_cost)  FROM PurchaseDetail) AS total_purchases;

SELECT p.product_id, p.product_name, c.category_name,
       COALESCE(pu.qty, 0) AS total_purchased,
       COALESCE(sa.qty, 0) AS total_sold,
       p.stock_quantity    AS current_stock
FROM Product p
JOIN Category c ON c.category_id = p.category_id
LEFT JOIN (SELECT product_id, SUM(quantity) AS qty
           FROM PurchaseDetail GROUP BY product_id) pu ON pu.product_id = p.product_id
LEFT JOIN (SELECT product_id, SUM(quantity) AS qty
           FROM SaleDetail GROUP BY product_id) sa     ON sa.product_id = p.product_id
ORDER BY p.product_id;
