-- List all rentals that have not yet been returned (i.e. return_date is NULL).

SELECT r.rental_id, r.rental_date, r.return_date
FROM rental r
WHERE r.return_date IS NULL;