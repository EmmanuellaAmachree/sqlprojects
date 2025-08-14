#Question 1
USE classicmodels;
select count(employeeNumber)
from  employees

#Question 2
USE classicmodels;
select count(reportsto)
from employees

#Question 3
USE classicmodels;
SELECT count(city)
from offices

#Question 4
USE classicmodels;
SELECT count(distinct country)
FROM offices

# Question 5
USE classicmodels;
SELECT ordernumber,
productcode,
quantityordered,
priceeach,
quantityordered*priceeach AS total_order_cost
from orderdetails

#Question 6
USE classicmodels;
SELECT sum(quantityordered)
FROM orderdetails


# Question 6
USE classicmodels;
SELECT max(priceeach)
FROM orderdetails

#correction 7
USE classicmodels;
SELECT sum(priceeach*quantityordered)
FROM orderdetails

# Question 8
USE classicmodels;
SELECT min(productcode) 
FROM orderdetails

USE classicmodels;
SELECT min(quantityordered)#8
FROM orderdetails

use classicmodels;
select *
from orderdetails

#	Question 9
USE classicmodels;
SELECT avg(priceeach)
FROM orderdetails

# Question 10
USE classicmodels;
SELECT avg(priceeach),
min(priceeach),
max(priceeach)
FROM orderdetails

#Question 11
USE classicmodels;
SELECT quantityinstock*buyprice AS total_purchase
FROM products

#Question 12
USE classicmodels;
SELECT quantityinstock*MSRP AS total_MSRP
FROM products
#Question 13
SELECT productVendor,
productname,
quantityinstock*buyprice AS total_purchase,
quantityinstock*MSRP AS total_MSRP,
MSRP - buyprice AS profit_margin
FROM products

#Question 14
USE classicmodels;
SELECT sum(buyprice)
FROM products

#Question 15
USE classicmodels;
SELECT sum(MSRP)
FROM products

USE classicmodels;
SELECT *
FROM products