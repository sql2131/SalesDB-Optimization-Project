# SalesDB Optimization & Reporting Project

## Project Overview
This project demonstrates **database optimization and advanced reporting** using SQL.  
It simulates a **Sales Management System** with Customers, Products, Orders, and Suppliers tables.  
The goal is to design an optimized database and generate insights using advanced SQL queries.

## Database Schema
- **Tables**: Customers, Products, Orders, OrderDetails, Suppliers
- **Relationships**:
  - Customers ↔ Orders (1:M)
  - Orders ↔ OrderDetails (1:M)
  - Products ↔ OrderDetails (1:M)
  - Suppliers ↔ Products (1:M)

> Optional: Include an ER diagram image here for a visual reference.

## Features
- Inserted **100+ rows of sample data**  
- Applied **indexes** to improve query performance  
- Wrote **advanced queries** for reporting  

## Optimization Techniques
- Indexing on frequently queried columns: `CustomerID`, `OrderDate`, `ProductID`  
- Efficient queries using JOINs, aggregation, and filtering  

## Advanced Reporting Queries
1. Total Sales per Month  
2. Top 5 Customers by Total Spend  
3. Products with Low Stock  
4. Monthly Sales by Region  
5. Products Never Sold  

## How to Run
1. Open **MySQL Workbench** (or any SQL tool)  
2. Run `salesdb_project.sql` to create the database, tables, and sample data  
3. Execute queries to see reporting results  

## Optional: Power BI Dashboard
- Connect Power BI to the SQL database to create interactive dashboards:  
  - Monthly Sales Trend  
  - Top Customers & Products  
  - Stock Alerts  

## GitHub Link
[Your GitHub Repository URL here]
