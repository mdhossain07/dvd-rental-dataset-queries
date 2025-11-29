-- Display the address (street + city + country) for a given staff member.

SELECT s.username, a.address, ct.city, ctry.country
FROM staff s
JOIN address a ON s.address_id = a.address_id
JOIN city ct ON a.city_id = ct.city_id
JOIN country ctry ON ct.country_id = ctry.country_id