-- For each film, list its title and how many copies (inventory count) are available across all stores.

SELECT film.title, COUNT(inventory.inventory_id) AS inventory_count
FROM film
JOIN inventory ON film.film_id = inventory.film_id
GROUP BY film.title
ORDER BY inventory_count DESC;