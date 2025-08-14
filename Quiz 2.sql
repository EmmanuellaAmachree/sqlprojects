# 1
USE classicmodels;
SELECT count(jobtitle)
FROM employees
WHERE jobtitle = 'sales rep';




# 2
USE classicmodels;
SELECT *
FROM employees
WHERE officecode =6 AND jobtitle = 'sales rep';

#3
USE classicmodels;
SELECT *
FROM customers
WHERE contactfirstname like '%co'

# 4
USE classicmodels;
SELECT *
FROM orders
WHERE orderdate >= '2004-01-01' AND orderdate < '2005-01-01' AND status = 'Cancelled' 

USE classicmodels;
SELECT *
FROM orders
WHERE orderdate like '2004%'  And status = 'Cancelled'
#5
USE classicmodels;
SELECT *
FROM payments
WHERE checknumber like 'GB%' OR amount > 70000

# 6
USE classicmodels;
SELECT *
FROM products
WHERE productname REGEXP 'bmw|ford|chevy' 

# 7
USE classicmodels;
SELECT *
FROM offices 
WHERE country REGEXP 'USA|FRANCE|GERMANY' 

# use like here to try
SELECT *
FROM offices 
WHERE country LIKE '%USA%'
OR  country LIKE'%FRANCE%'
OR country LIKE'%GERMANY%' 


#8 
USE classicmodels;
SELECT customername,
phone,
country,
creditlimit
FROM customers 
WHERE country ='france' AND creditlimit>50000

#9
USE classicmodels;
SELECT sum(quantityinstock)
FROM products

#10
USE classicmodels;
SELECT *
FROM customers
ORDER BY contactlastname 
LIMIT 25

# 11 
USE classicmodels;
SELECT *
FROM customers
ORDER BY creditlimit 
LIMIT 5
