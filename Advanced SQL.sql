## Q1. What is a Common Table Expression (CTE), and how does it improve SQL query readability?

## A Common Table Expression (CTE) is a temporary result set that is defined using the WITH clause and can be used within a SQL query. 
## It acts like a temporary table that exists only during the execution of that query.

## Q2. Why are some views updatable while others are read-only? Explain with an example.

/* A view is a virtual table created from a query. Some views are updatable, meaning data can be inserted, updated,
 or deleted through them, while others are read-only.
A view is updatable when:
It is based on a single table.
It does not use aggregate functions (SUM, AVG, etc.).
It does not use GROUP BY, DISTINCT, or joins.*/


## Q3. What advantages do stored procedures offer compared to writing raw SQL queries repeatedly?

/*Stored procedures are precompiled SQL programs stored in the database that can be executed whenever needed.
They offer several advantages:
1.Reusability – The same procedure can be used multiple times without rewriting the SQL query.
2.Better performance – Stored procedures are compiled once and stored in the database, so execution is faster.
3.Improved security – Users can be given permission to run the procedure without giving direct access to the tables.
4.Maintainability – If the logic changes, only the stored procedure needs to be updated instead of modifying many queries in different applications.*/

## Q4. What is the purpose of triggers in a database? Mention one use case where a trigger is essential.

/*A trigger is a special type of stored procedure that automatically executes when a specific event occurs in a table, 
such as INSERT, UPDATE, or DELETE.
The main purpose of triggers is to automatically enforce rules, maintain data integrity,
or log changes in the database.
Use case example: Audit logging-
Suppose a company wants to track when employee salaries are changed. 
A trigger can automatically record the change in an audit table.*/

## Q5. Explain the need for data modelling and normalization when designing a database.

/*Data modelling is the process of designing the structure of a database by defining tables, relationships, and data types. 
It helps developers understand how data will be stored and connected.
Normalization is a technique used to organize data in a database to reduce redundancy and improve data integrity.*/

create table products
(productID int primary key,
ProductNAME varchar(100),
Category varchar(50),
price decimal(10,2));

insert into products
values
(1,'Keyboard','Electronics',1200),
(2,'Mouse','Electronics',800),
(3,'Chair','Furniture',2500),
(4,'Desk','Furniture',5500);

create table sales
(salesID int primary key,
ProductID int,
Quantity int,
saleDATE date,
foreign key (productID) references products(productID));

insert into sales
values
(1,1,4,'2024-01-05'),
(2,2,10,'2024-01-06'),
(3,3,2,'2024-01-10'),
(4,4,1,'2024-01-11');

## Q6. Write a CTE to calculate the total revenue for each product. (Revenues = Price × Quantity), and return only products where  revenue > 3000.

WITH RevenueCTE AS (
SELECT 
p.ProductID,ProductName,Price,Quantity,
(Price * Quantity) AS Revenue
FROM Products p
JOIN Sales s 
ON p.ProductID = s.ProductID)
SELECT ProductID, ProductName, Revenue
FROM RevenueCTE
WHERE Revenue > 3000;

## Q7. Create a view named vw_CategorySummary that shows:Category, TotalProducts, AveragePrice.

create view vw_categorySummary as
select category, count(productID), avg(price)
from products 
group by category;

select * from vw_categorySummary;

## Q8. Create an updatable view containing ProductID, ProductName, and Price. Then update the price of ProductID = 1 using the view.

create view vw_productdetails as
select productID , productname,price 
from products;

update vw_productdetails
set price = 1500
where productID=1;

## Q9. Create a stored procedure that accepts a category name and returns all products belonging to that category.

DELIMITER //
CREATE PROCEDURE GetProductsByCategory(IN category_name VARCHAR(50))
BEGIN
SELECT * FROM Products
WHERE Category = category_name;
END //
DELIMITER ;

call  GetProductsByCategory('electronics');









