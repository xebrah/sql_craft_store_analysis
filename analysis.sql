-- Question 1: query to retrieve the full name and city of all customers.
SELECT first_name || ' ' || last_name AS full_name, city FROM CUSTOMERS

-- Question 2: query to list all products with a price greater than 30,000 UGX.
SELECT * FROM PRODUCTS WHERE price > 30000

-- Question 3: query to find the total number of orders placed.
SELECT COUNT(*) AS total_orders_placed FROM ORDERS

-- Question 4: query that shows the order_id, the customer's first_name, and the product_name for every order.
SELECT o.order_id, c.first_name, p.product_name from ORDERS o
INNER JOIN CUSTOMERS c ON o.customer_id = c.customer_id
INNER JOIN PRODUCTS p ON o.product_id = p.product_id

-- Question 5: query to find out how many orders each customer has placed. The result should show the customer's first_name and the total_orders they have made.
SELECT c.first_name, COUNT(o.order_id) AS total_orders FROM CUSTOMERS c
LEFT JOIN ORDERS o ON c.customer_id = o.customer_id
GROUP BY c.customer_id

-- Question 6: query to calculate the total revenue for each order line. The result should include the order_id, product_name, and a new column called total_price (which is quantity * price).
SELECT o.order_id, p.product_name, (o.quantity * p.price) AS total_price FROM ORDERS o
INNER JOIN PRODUCTS p ON o.product_id = p.product_id
ORDER BY o.order_id

-- Question 7: query that lists each customer's full name and the total amount of money they have spent in the store. Order the results so that the customer who has spent the most appears first.
SELECT c.first_name || ' ' || c.last_name AS full_name, 
       SUM(o.quantity * p.price) AS total_spent
FROM CUSTOMERS c
LEFT JOIN ORDERS o ON c.customer_id = o.customer_id
LEFT JOIN PRODUCTS p ON o.product_id = p.product_id
GROUP BY c.customer_id
ORDER BY total_spent DESC