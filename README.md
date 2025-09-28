## Task 4: SQL for Data Analysis



**Objective:**



* Use SQL queries to extract and analyze data from an Ecommerce database.
* Files in this Repository
* sql\_ecommerce4.sql - Contains database schema, sample data inserts, and SQL queries.
* screenshots - Folder containing screenshots of query outputs.



**Tools Used:**



MySQL / PostgreSQL / SQLite (choose one depending on your setup)



**Dataset Schema:**



The database simulates an Ecommerce system with the following tables:

* Customers (customer\_id, name, email, city, country)
* Products (product\_id, product\_name, category, price)
* Orders (order\_id, customer\_id, order\_date, status)
* Order\_Details (order\_detail\_id, order\_id, product\_id, quantity)



Steps to Run:



1. Clone this repository:
2. git clone <your-repo-link>
3. cd <your-repo-name>



Open your SQL client (MySQL Workbench, pgAdmin, or SQLite Browser).



Import and run the SQL script:



SOURCE sql\_ecommerce4.sql;



Verify tables and data:

SHOW TABLES;

SELECT \* FROM Customers;



Queries Implemented



The SQL file includes:



SELECT, WHERE, ORDER BY, GROUP BY



INNER JOIN, LEFT JOIN, RIGHT JOIN



Subqueries



Aggregate functions (SUM, AVG)



Creating Views (Customer\_Sales)



Index optimization

