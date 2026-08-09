# PostgreSQL E-Commerce Database

A small PostgreSQL database project built to practice relational database design and raw SQL.

The project models a simplified e-commerce system with customers, products, orders, and order items. It focuses on normalization, relationships, data integrity, joins, aggregations, subqueries, date analysis, and indexing.

This is a learning/portfolio project rather than a production application.

## Project Overview

The database contains four main entities:

- Customers
- Products
- Orders
- Order Items

The project covers:

- Relational schema design
- Primary and foreign keys
- Normalization
- Constraints and data integrity
- SQL joins
- Aggregations
- `GROUP BY` and `HAVING`
- `COALESCE`
- Subqueries
- Date-based analysis
- Indexes
- `EXPLAIN` and `EXPLAIN ANALYZE`

## Project Structure

The repository contains the following files:

- `schema.sql` — Creates the database schema and relationships.
- `seed.sql` — Inserts fictional sample data.
- `queries.sql` — Contains SQL challenges and analytical queries.
- `constraints_tests.sql` — Contains deliberately invalid statements used to test database constraints.
- `indexes.sql` — Contains indexes used to explore query performance.
- `README.md` — Project documentation.
- `.gitignore` — Files and directories excluded from version control.

## Database Design

The database uses a normalized relational structure.

The main relationships are:

- One customer can have many orders.
- One order can contain many order items.
- One product can appear in many order items.
- `order_items` connects orders and products.

The structure can be summarized as:

`customers → orders → order_items ← products`

### Customers

Stores customer information.

Columns include:

- `customer_id` — Primary key
- `first_name`
- `last_name`
- `email`
- `phone`
- `created_at`

### Products

Stores products available in the catalog.

Columns include:

- `product_id` — Primary key
- `name`
- `description`
- `price`
- `stock_quantity`
- `created_at`

### Orders

Represents orders placed by customers.

Columns include:

- `order_id` — Primary key
- `customer_id` — Foreign key
- `order_date`
- `status`

### Order Items

Represents the individual products contained in each order.

Columns include:

- `order_item_id` — Primary key
- `order_id` — Foreign key
- `product_id` — Foreign key
- `quantity`
- `unit_price`

## Normalization

The schema separates different entities to reduce unnecessary data duplication.

For example, customer information is stored in the `customers` table rather than being repeated in every order.

Product information is similarly stored in the `products` table, while `order_items` records which products were purchased, their quantities, and their prices.

This design follows common relational database normalization principles and keeps customer and product information from being unnecessarily duplicated.

## Why `unit_price` Is Stored in `order_items`

The `products` table contains the current catalog price through `products.price`.

The `order_items` table also stores `unit_price`.

This is intentional because product prices can change over time.

For example, a product might cost €80 when purchased and later increase to €100.

The historical order should still record €80 as the price actually paid.

Therefore:

- `products.price` represents the current catalog price.
- `order_items.unit_price` represents the price at the time of purchase.

## Data Integrity

The database uses PostgreSQL constraints to protect data quality.

### Primary Keys

Each table has a unique primary key:

- `customers.customer_id`
- `products.product_id`
- `orders.order_id`
- `order_items.order_item_id`

### Foreign Keys

Foreign keys enforce relationships between tables.

For example, `orders.customer_id` references `customers.customer_id`.

This prevents an order from referencing a customer that does not exist.

### Check Constraints

Examples include:

- `quantity > 0`
- `price >= 0`
- `stock_quantity >= 0`

Order status values are also restricted to valid values.

### Unique Constraints

Customer email addresses are unique, preventing multiple customers from using the same email address.

## SQL Concepts Practiced

### Basic SQL

- `SELECT`
- `WHERE`
- `ORDER BY`

### Joins

- `INNER JOIN`
- `LEFT JOIN`
- Multiple-table joins

### Aggregations

- `SUM()`
- `COUNT()`
- `AVG()`
- `MAX()`

### Grouping

- `GROUP BY`
- `HAVING`

### Missing Values

- `COALESCE()`

### Subqueries

Subqueries are used for analytical questions such as:

- Orders above the average order value
- Customers spending above average
- Finding the most expensive ordered product

### Date Analysis

The project includes queries for:

- Filtering orders by date
- Calculating monthly revenue
- Working with PostgreSQL timestamps

### Performance

The project also introduces:

- Indexes
- `EXPLAIN`
- `EXPLAIN ANALYZE`

## Example Business Questions

The queries in this project answer questions such as:

- Which products cost more than €100?
- Which products have more than 20 items in stock?
- Which customers have never placed an order?
- Which products have never been ordered?
- What is the total value of each order?
- How much has each customer spent?
- Which customers have spent more than €300?
- Which products have sold the most units?
- Which products generated the most revenue?
- What is the average order value?
- Which orders are above the average order value?
- How much revenue was generated each month?
- Which customers spend more than the average customer?

## Indexing

The project explores indexes on columns commonly used for joins and filtering.

Examples include:

- `orders.customer_id`
- `orders.order_date`
- `order_items.product_id`

Primary keys and unique constraints already provide indexes in PostgreSQL, so unnecessary duplicate indexes are avoided.

Query performance can be inspected using `EXPLAIN` and `EXPLAIN ANALYZE`.

## Constraint Testing

The project includes separate tests that intentionally attempt invalid operations, such as:

- Negative product prices
- Negative stock quantities
- Invalid customer references
- Invalid order statuses
- Invalid order item references

The purpose is to verify that PostgreSQL correctly enforces the schema's constraints.

These statements are kept separate from the normal database setup so they do not interfere with the sample dataset.

## Getting Started

### Requirements

- PostgreSQL 18+
- VS Code
- PostgreSQL VS Code extension or `psql`
- Git

### 1. Clone the repository

Replace `<repository-url>` with the URL of this repository.

`git clone <repository-url>`

Then enter the project directory:

`cd postgresql-ecommerce-sql`

### 2. Create the database

Create a PostgreSQL database named `ecommerce_db`.

`CREATE DATABASE ecommerce_db;`

Connect to it with `psql`:

`psql -U postgres -d ecommerce_db`

### 3. Create the schema

Run `schema.sql` against the database.

Using `psql`:

`\i schema.sql`

### 4. Insert the sample data

Run:

`\i seed.sql`

### 5. Create indexes

Run:

`\i indexes.sql`

### 6. Run the queries

Open `queries.sql` and execute the challenges individually.

The queries progress from basic SQL to joins, aggregations, subqueries, date analysis, and analytical reporting.

## Final Reports

The project concludes with two analytical reports.

### Customer Analytics

The customer report includes:

- Customer ID
- Customer name
- Number of orders
- Total items purchased
- Total spending
- Average order value

Customers with no orders are included in the report.

### Inventory Analytics

The inventory report includes:

- Product ID
- Product name
- Current stock
- Total quantity sold
- Total revenue

Products that have never been ordered are also included.

## What I Practiced

This project helped reinforce the following database concepts:

- Designing normalized relational schemas
- Identifying entities and relationships
- Primary and foreign keys
- Referential integrity
- Check and unique constraints
- One-to-many relationships
- Many-to-many relationships through a junction table
- Multi-table joins
- Aggregations
- `GROUP BY` and `HAVING`
- Handling missing data with `LEFT JOIN` and `COALESCE`
- Subqueries
- Date-based reporting
- Indexing
- Query execution plans
- SQL-based analytical reporting

## Tech Stack

- PostgreSQL — Relational database
- SQL — Schema design and querying
- VS Code — Development environment
- Git — Version control
- GitHub — Repository hosting

## Project Status

Completed.

This project was built as a hands-on SQL and relational database exercise.

The focus was on understanding how relational databases are designed and queried rather than building a full application around the database.

## Author

**Hachem Brahimi**

GitHub: [@hacha007](https://github.com/hacha007)