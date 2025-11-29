-- List all films (title) belonging to a specific category (e.g. category_id = 1).

SELECT f.title as film_title, c.category_id, c.name as category_name
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.category_id = 1