-- List all customers who never made a payment.

SELECT c.first_name || c.last_name AS customer_name, c.email As customer_email
FROM customer c
LEFT JOIN payment p ON c.customer_id = p.customer_id
WHERE p.customer_id IS NULL;



