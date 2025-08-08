 eCommerce SQL Database Project

This project demonstrates the creation and usage of a relational SQL database for an eCommerce platform. It includes table creation, advanced querying techniques, indexing, and the use of views for analytical purposes.

---

 Project Structure

- `schema.sql` – Contains the SQL code to create and structure the database.
- `queries.sql` – A collection of queries using SELECT, WHERE, GROUP BY, JOINs, subqueries, aggregate functions, and more.
- `views.sql` – SQL views for analytical reporting.
- `indexes.sql` – Indexes to optimize query performance.
- `README.md` – Project documentation.

---

 Database Design

### Tables:

- **Customers** – Stores customer info (ID, Name, Email, Country)
- **Products** – Stores product details (ID, Name, Price, Category)
- **Orders** – Stores order headers (ID, CustomerID, OrderDate)
- **OrderDetails** – Stores detailed order lines (OrderID, ProductID, Quantity)

---

 Features

 SQL Operations Demonstrated:

- **SELECT, WHERE, ORDER BY, GROUP BY**
- **JOINS**: INNER JOIN, LEFT JOIN, RIGHT JOIN
- **Subqueries**
- **Aggregate Functions**: SUM, AVG
- **Views**: For clean and reusable business analysis
- **Indexing**: For query performance optimization

---

 Example Queries

### 1. Top-selling Products
```sql
SELECT ProductName, SUM(Quantity) AS TotalSold
FROM OrderDetails
JOIN Products ON OrderDetails.ProductID = Products.ProductID
GROUP BY ProductName
ORDER BY TotalSold DESC;
