# Inventory and Stock Management System

A MySQL database project for the **Database Management System (CSE 205)** course, **Group 8**.

The database keeps track of a business's stock: the products and their categories, the suppliers the business buys from, purchases from those suppliers, and sales to customers. Purchases add stock and sales reduce it, so the business can see current stock, low-stock items, best-selling products and total sales versus total purchases.

## Features

- 7 related tables in Third Normal Form (3NF), using the InnoDB engine
- PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE, CHECK and DEFAULT constraints
- Composite keys in the two detail tables
- Realistic sample data (10 categories, 10 suppliers, 31 products, 10 purchases, 12 sales)
- 19 SQL queries covering WHERE, ORDER BY, aggregates, GROUP BY, HAVING, INNER/LEFT/RIGHT/multi-table JOINs, subqueries, INSERT, UPDATE and DELETE
- 3 views, 2 indexes, and COMMIT and ROLLBACK transaction demos

## Technologies

- MySQL 8.0.16 or newer (needed for CHECK constraints)
- InnoDB storage engine
- draw.io for the ER diagram

## Database Tables

| Table | Description |
|---|---|
| Category | Product categories |
| Supplier | Suppliers with contact details |
| Product | Products with price and current stock quantity |
| Purchase | A purchase order from one supplier |
| PurchaseDetail | Products, quantities and unit costs in each purchase (composite key) |
| Sale | A sale to one customer |
| SaleDetail | Products, quantities and unit prices in each sale (composite key) |

Relationships: Category 1:M Product, Supplier 1:M Purchase, Purchase 1:M PurchaseDetail, Sale 1:M SaleDetail, and Product 1:M both PurchaseDetail and SaleDetail.

## Project Files

| Order | File | Description |
|---|---|---|
| 1 | `01_schema_tables.sql` | Creates the database and the 7 tables with all constraints |
| 2 | `02_sample_data.sql` | Inserts the sample data and sets the starting stock |
| 3 | `03_basic_queries.sql` | WHERE, ORDER BY, aggregates, GROUP BY, HAVING, INNER JOIN, INSERT, UPDATE, DELETE |
| 4 | `04_advanced_queries.sql` | LEFT/RIGHT/multi-table JOINs, subqueries, totals and reports |
| 5 | `05_views_index_transactions.sql` | 2 indexes, 3 views, and COMMIT and ROLLBACK demos |

## How to Run

1. Install MySQL 8.0.16 or newer.
2. Download the files and open a terminal in the folder that contains them.
3. Log in to MySQL:
   ```
   mysql -u root -p
   ```
4. Run the files **in order**:
   ```
   source 01_schema_tables.sql;
   source 02_sample_data.sql;
   source 03_basic_queries.sql;
   source 04_advanced_queries.sql;
   source 05_views_index_transactions.sql;
   ```
5. Check that it worked:
   ```
   USE inventory_db;
   SHOW TABLES;
   ```

Run file 05 last, because the transaction demos change the data. Running file 01 again drops and rebuilds the database, so it resets everything.

## Group Members

| Name | Student ID |
|---|---|
| Rakibul Islam | 252062 |
| MD Foysal Hossain | 252002 |
| Jabid Al Mahmud | 252068 |

## License

For educational use.
