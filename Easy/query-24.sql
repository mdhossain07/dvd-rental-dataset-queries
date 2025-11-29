-- Display the address (street + city + country) for a given customer.

SELECT c.first_name, a.address, ct.city, ctry.country
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ct ON a.city_id = ct.city_id
JOIN country ctry ON ct.country_id = ctry.country_id