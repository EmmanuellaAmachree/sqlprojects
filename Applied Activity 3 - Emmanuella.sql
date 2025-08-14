
# Question 1
USE sql_hr;
SELECT e.employee_id, 
e.first_name,
e.last_name,
m.first_name AS managername,
o.city
FROM employees e
JOIN offices o
  ON e.office_id = o.office_id
LEFT JOIN employees m
   ON m.employee_id = e.reports_to 
   
   # Question 2
USE sql_invoicing;
SELECT c.name, i.invoice_id AS 'invoice number',
	   p.amount, 
       i.number,
       i.invoice_total AS 'total amount'
FROM invoices i 
LEFT JOIN clients c
	ON i.client_id = c.client_id
LEFT JOIN payments p
	ON i.invoice_id = p.invoice_id
    
# question 3

USE sql_store;
SELECT c.customer_id, c.first_name, c.last_name,
	o.order_id, SUM(oi.quantity) AS 'Total Order'
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON oi.order_id = o.order_id
    GROUP BY oi.order_id

# Question 4

USE sql_store;
SELECT o.shipper_id,
    sh.name AS shipper_name,
    COUNT(o.order_id) AS total_orders
FROM orders o
RIGHT JOIN shippers sh 
    ON o.shipper_id = sh.shipper_id
GROUP BY o.shipper_id, sh.name
ORDER BY total_orders DESC;

# Question 5
 USE sql_invoicing;
 SELECT c.name, c.address,c.city,c.state
 FROM clients c

UNION 

SELECT cm.first_name AS name, cm.address, cm.city, cm.state
FROM sql_store.customers cm
WHERE cm.state = 'CA'
