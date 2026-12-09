# Normalization up to Third Normal Form (3NF)

**Project:** Inventory and Stock Management System
**Course:** Database Management System (CSE 205), Group 8

## 1. What is normalization?

Normalization is the process of organizing tables so that each fact is stored only once. It removes repeated data and prevents three kinds of problems:

- **Insert problem:** a fact cannot be stored without storing something unrelated.
- **Update problem:** a change has to be made in many rows, and missing one causes inconsistent data.
- **Delete problem:** deleting one fact accidentally deletes another.

## 2. Starting point: one flat table

Imagine the whole system stored in a single table of sales, where each row is one product sold in one sale:

| sale_id | sale_date | customer_name | product_id | product_name | category_id | category_name | price | quantity | unit_price |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 2025-02-15 | Rahim Traders | 1 | Wireless Mouse | 1 | Electronics | 25.00 | 30 | 25.00 |
| 1 | 2025-02-15 | Rahim Traders | 2 | USB Keyboard | 1 | Electronics | 45.00 | 20 | 45.00 |
| 1 | 2025-02-15 | Rahim Traders | 3 | LED Monitor 22" | 1 | Electronics | 180.00 | 5 | 180.00 |

The customer and date are repeated on every row of the sale, and the category name is repeated for every product in that category. This is the problem normalization solves.

## 3. First Normal Form (1NF)

**Rule:** every column holds a single atomic value, there are no repeating groups, and the table has a primary key.

Before 1NF, a sale could be stored as one row with a list of products in one cell, such as "Wireless Mouse, USB Keyboard, LED Monitor". That breaks the rule.

To reach 1NF, each product in each sale gets its own row, as in the flat table above. The primary key is the pair **(sale_id, product_id)**.

## 4. Second Normal Form (2NF)

**Rule:** the table is in 1NF, and every non-key column depends on the **whole** primary key, not on only a part of it.

In the flat table the key is (sale_id, product_id), but some columns depend on only one half of it:

| Depends only on | Columns |
|---|---|
| sale_id | sale_date, customer_name |
| product_id | product_name, category_id, category_name, price |
| both sale_id and product_id | quantity, unit_price |

These are partial dependencies. To remove them, the table is split:

- **Sale** (sale_id, customer_name, sale_date)
- **Product** (product_id, product_name, category_id, category_name, price)
- **SaleDetail** (sale_id, product_id, quantity, unit_price)

In SaleDetail, quantity and unit_price depend on the whole key: how many units of that product were sold in that sale, and at what price. The same split is applied to purchases, giving **Purchase** and **PurchaseDetail** (purchase_id, product_id, quantity, unit_cost).

## 5. Third Normal Form (3NF)

**Rule:** the table is in 2NF, and no non-key column depends on another non-key column (there are no transitive dependencies).

In the Product table above, category_name depends on category_id, and category_id depends on product_id:

```
product_id  ->  category_id  ->  category_name
```

So the category name is repeated for every product in the same category. To remove this transitive dependency, the category is moved into its own table:

- **Category** (category_id, category_name)
- **Product** (product_id, product_name, category_id, price, stock_quantity)

The same idea applies to suppliers. A purchase stores only supplier_id, and the supplier's name, phone, email and address are stored once in **Supplier**:

```
purchase_id  ->  supplier_id  ->  supplier_name, phone, email, address
```

## 6. Final tables and their dependencies

| Table | Primary key | Functional dependencies |
|---|---|---|
| Category | category_id | category_id -> category_name |
| Supplier | supplier_id | supplier_id -> supplier_name, phone, email, address |
| Product | product_id | product_id -> product_name, category_id, price, stock_quantity |
| Purchase | purchase_id | purchase_id -> supplier_id, purchase_date |
| Sale | sale_id | sale_id -> customer_name, sale_date |
| PurchaseDetail | (purchase_id, product_id) | (purchase_id, product_id) -> quantity, unit_cost |
| SaleDetail | (sale_id, product_id) | (sale_id, product_id) -> quantity, unit_price |

In every table, each non-key column depends on the key, the whole key and nothing but the key. There are no partial dependencies and no transitive dependencies, so **all seven tables are in 1NF, 2NF and 3NF**.

## 7. Result: the 3NF design

```
Category (category_id PK, category_name)
Supplier (supplier_id PK, supplier_name, phone, email, address)
Product (product_id PK, product_name, category_id FK, price, stock_quantity)
Purchase (purchase_id PK, supplier_id FK, purchase_date)
Sale (sale_id PK, customer_name, sale_date)
PurchaseDetail (purchase_id PK/FK, product_id PK/FK, quantity, unit_cost)
SaleDetail (sale_id PK/FK, product_id PK/FK, quantity, unit_price)
```

Because of this design, each fact is stored once. Renaming a category or changing a supplier's phone number is a single update in a single place.

## 8. Design notes

- **unit_price and unit_cost:** SaleDetail.unit_price and PurchaseDetail.unit_cost are not redundant copies of Product.price. A product price can change later, and each sale or purchase must remember the price that was actually used at that time.
- **stock_quantity:** Product.stock_quantity could also be calculated as total purchased minus total sold. It is stored on purpose so the current stock can be read quickly, and because the requirements ask the system to maintain stock information.
- **Customers:** Sale stores customer_name directly, because the requirements do not ask for customer details. A separate Customer table could be added if they are needed later.
