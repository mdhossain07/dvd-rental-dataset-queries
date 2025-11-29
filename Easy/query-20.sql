-- Find all categories that have no films associated (i.e. categories with zero entries in film_category).

SELECT name as category_name, c.category_id
FROM category c
LEFT JOIN film_category fc ON c.category_id = fc.category_id
WHERE fc.film_id IS NULL