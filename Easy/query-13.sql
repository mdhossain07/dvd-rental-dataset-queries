-- Find all films released in year 2006 (or any given year) — film title + release_year.

SELECT title, release_year
FROM film
WHERE release_year = 2006;