-- List all customers with their first name, last name, and email (or whatever unique identifier).

SELECT first_name, last_name, first_name || last_name AS full_name, email
FROM customer