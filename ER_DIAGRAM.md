# ER Diagram Report

**Project:** Inventory and Stock Management System
**Course:** Database Management System (CSE 205), Group 8
**Database:** MySQL (InnoDB)

## 1. Overview

The database tracks the stock of a business. It stores products and their categories, suppliers, purchases made from suppliers, and sales made to customers. Purchases add stock and sales reduce it.

The design has **7 entities**: Category, Supplier, Product, Purchase, PurchaseDetail, Sale and SaleDetail.

## 2. ER Diagram

```mermaid
erDiagram
    Category ||--o{ Product : "contains"
    Supplier ||--o{ Purchase : "supplies"
    Purchase ||--|{ PurchaseDetail : "has lines"
    Product  ||--o{ PurchaseDetail : "bought in"
    Sale     ||--|{ SaleDetail : "has lines"
    Product  ||--o{ SaleDetail : "sold in"

    Category {
        int category_id PK
        varchar category_name UK
    }

    Supplier {
        int supplier_id PK
        varchar supplier_name
        varchar phone
        varchar email UK
        varchar address
    }

    Product {
        int product_id PK
        varchar product_name
        int category_id FK
        decimal price
        int stock_quantity
    }

    Purchase {
        int purchase_id PK
        int supplier_id FK
        date purchase_date
    }

    PurchaseDetail {
        int purchase_id PK, FK
        int product_id PK, FK
        int quantity
        decimal unit_cost
    }

    Sale {
        int sale_id PK
        varchar customer_name
        date sale_date
    }

    SaleDetail {
        int sale_id PK, FK
        int product_id PK, FK
        int quantity
        decimal unit_price
    }
```

**How to read the symbols (crow's foot notation):**
- `||` means exactly one
- `o{` means zero or many
- `|{` means one or many

## 3. Entities and Attributes

### Category
| Attribute | Type | Key | Constraints |
|---|---|---|---|
| category_id | INT | Primary key | AUTO_INCREMENT |
| category_name | VARCHAR(50) | | NOT NULL, UNIQUE |

### Supplier
| Attribute | Type | Key | Constraints |
|---|---|---|---|
| supplier_id | INT | Primary key | AUTO_INCREMENT |
| supplier_name | VARCHAR(100) | | NOT NULL |
| phone | VARCHAR(20) | | NOT NULL |
| email | VARCHAR(100) | | UNIQUE |
| address | VARCHAR(200) | | |

### Product
| Attribute | Type | Key | Constraints |
|---|---|---|---|
| product_id | INT | Primary key | AUTO_INCREMENT |
| product_name | VARCHAR(100) | | NOT NULL |
| category_id | INT | Foreign key (Category) | NOT NULL |
| price | DECIMAL(10,2) | | NOT NULL, CHECK (price > 0) |
| stock_quantity | INT | | NOT NULL, DEFAULT 0, CHECK (stock_quantity >= 0) |

### Purchase
| Attribute | Type | Key | Constraints |
|---|---|---|---|
| purchase_id | INT | Primary key | AUTO_INCREMENT |
| supplier_id | INT | Foreign key (Supplier) | NOT NULL |
| purchase_date | DATE | | NOT NULL, DEFAULT current date |

### PurchaseDetail
| Attribute | Type | Key | Constraints |
|---|---|---|---|
| purchase_id | INT | Primary key (composite), foreign key (Purchase) | NOT NULL |
| product_id | INT | Primary key (composite), foreign key (Product) | NOT NULL |
| quantity | INT | | NOT NULL, CHECK (quantity > 0) |
| unit_cost | DECIMAL(10,2) | | NOT NULL, CHECK (unit_cost > 0) |

### Sale
| Attribute | Type | Key | Constraints |
|---|---|---|---|
| sale_id | INT | Primary key | AUTO_INCREMENT |
| customer_name | VARCHAR(100) | | NOT NULL |
| sale_date | DATE | | NOT NULL, DEFAULT current date |

### SaleDetail
| Attribute | Type | Key | Constraints |
|---|---|---|---|
| sale_id | INT | Primary key (composite), foreign key (Sale) | NOT NULL |
| product_id | INT | Primary key (composite), foreign key (Product) | NOT NULL |
| quantity | INT | | NOT NULL, CHECK (quantity > 0) |
| unit_price | DECIMAL(10,2) | | NOT NULL, CHECK (unit_price > 0) |

## 4. Relationships and Cardinalities

| Relationship | Cardinality | Meaning |
|---|---|---|
| Category - Product | 1 : M | One category has many products. Each product belongs to exactly one category. A category may have no products yet. |
| Supplier - Purchase | 1 : M | One supplier can have many purchases. Each purchase is made from exactly one supplier. A supplier may have no purchases yet. |
| Purchase - PurchaseDetail | 1 : M | One purchase has one or more detail lines. |
| Product - PurchaseDetail | 1 : M | One product can appear in many purchase lines, or in none. |
| Sale - SaleDetail | 1 : M | One sale has one or more detail lines. |
| Product - SaleDetail | 1 : M | One product can appear in many sale lines, or in none. |

### Many-to-many relationships

- **Purchase and Product** are many-to-many: a purchase can contain many products, and a product can be bought many times. **PurchaseDetail** resolves this, with one row per product per purchase.
- **Sale and Product** are many-to-many in the same way. **SaleDetail** resolves it.

The primary key of each detail table is the pair of foreign keys, so a product can appear only once in a given order.

## 5. Foreign Keys and Referential Actions

| Foreign key | References | On delete | On update |
|---|---|---|---|
| Product.category_id | Category.category_id | RESTRICT | CASCADE |
| Purchase.supplier_id | Supplier.supplier_id | RESTRICT | CASCADE |
| PurchaseDetail.purchase_id | Purchase.purchase_id | CASCADE | CASCADE |
| PurchaseDetail.product_id | Product.product_id | RESTRICT | CASCADE |
| SaleDetail.sale_id | Sale.sale_id | CASCADE | CASCADE |
| SaleDetail.product_id | Product.product_id | RESTRICT | CASCADE |

- **RESTRICT** blocks deleting a parent row that is still in use, for example a category that still has products or a product that appears in the sales history.
- **CASCADE** on delete removes the detail lines when their purchase or sale is deleted, because they have no meaning without it.

## 6. Design Notes

- **Normalization:** all tables are in Third Normal Form. Product stores only `category_id` and Purchase stores only `supplier_id`, so category and supplier details are stored once.
- **unit_price and unit_cost:** these are stored in the detail tables because a product price can change later, and each order must keep the price actually used.
- **stock_quantity:** this value could also be calculated as total purchased minus total sold. It is stored on purpose so the current stock can be read quickly.
- **Customers:** Sale stores `customer_name` directly, because the requirements do not ask for customer details. A separate Customer table could be added later.
