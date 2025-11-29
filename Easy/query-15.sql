-- List films with rating = 'PG' (or any rating that exists).

SELECT title, rating
FROM film
WHERE rating = 'PG';