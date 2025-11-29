-- List all films belonging to category “Action” (use JOINs).

SELECT f.title as film_title, c.category_id, c.name as category_name
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Action';