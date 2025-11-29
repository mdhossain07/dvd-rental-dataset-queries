# DVD Rental Database - SQL Query Problems

A comprehensive collection of SQL practice problems organized by difficulty level, designed to help you master database querying using the DVD Rental sample database.

---

## 🎯 Easy

**Focus:** Basic SELECT statements, filtering, and simple JOINs

These problems are ideal for getting familiar with the database schema and fundamental SQL operations.

1. List all films (id + title) in the `film` table.
2. List all categories (id + name) in the `category` table.
3. Count how many films there are in total.
4. List all customers with their first name, last name, and email.
5. Find all stores (id + address_id + manager_staff_id).
6. List all staff members with their first and last names.
7. List all cities (id + name) in the `city` table.
8. List all countries in the `country` table.
9. List all addresses (id + address, city_id) from the `address` table.
10. Show all inventory items (id, film_id, store_id).
11. List all rentals, showing rental_id, rental_date, and return_date.
12. List all payments, showing payment_id, amount, and payment_date.
13. Find all films released in year 2006 (film title + release_year).
14. Find all films with length greater than 120 minutes.
15. List films with rating = 'PG' (or any specific rating).
16. Count how many staff members there are.
17. Count how many customers there are.
18. List all films (title) belonging to a specific category (e.g., category_id = 1).
19. List all films belonging to category "Action" (use JOINs).
20. Find all categories that have no films associated (categories with zero entries in `film_category`).
21. List all films that have no categories assigned (if any).
22. List all customers who never made a payment.
23. List all rentals that have not yet been returned (return_date is NULL).
24. Display the address (street + city + country) for a given customer.
25. Display the address for a given staff member (join staff → address → city → country).

---

## 🔄 Intermediate

**Focus:** JOINs, aggregations, GROUP BY, and simple subqueries

These problems require combining data from multiple tables and performing aggregate calculations.

1. For each film, list its title and how many copies (inventory count) are available across all stores.
2. For each store, count how many inventory items it has.
3. For each category, count how many films belong to that category.
4. List top 10 films with the most inventory copies.
5. List all films along with their categories (film title + category name).
6. For each customer, count how many rentals they have made.
7. For each customer, sum the total payment amount they have made.
8. Find the total revenue (sum of payment amounts) for the entire store.
9. For each film, count how many times it has been rented (count rentals via inventory → rental).
10. List films that have been rented more than 100 times.
11. Find the average rental duration (return_date – rental_date) across all rentals (only those returned).
12. For each customer, calculate their average spending per rental (total payments / rental count).
13. List customers who have spent more than the average total payment across all customers.
14. For each staff member, count how many payments they processed.
15. List the top 5 customers by total payments (descending).
16. List the top 5 films by total rental count.
17. For each category, compute the total number of rentals and total revenue (across all films in that category).
18. For each store, compute total number of rentals done by that store (via inventory → rental).
19. List all customers who have rented films from more than 3 distinct categories.
20. For each film, list the number of distinct customers who rented it.
21. List films which were never rented.
22. List customers who have rented the same film more than once.
23. List staff members who manage more than one store (if schema allows).
24. For each month (e.g., YYYY-MM), compute total rentals and total payments.
25. List latest 10 rentals (by rental_date) along with customer name and film title.
26. List movies (title) along with their actors (first + last name), one row per film–actor.
27. For each actor, count how many films they have acted in.
28. List top 5 actors by number of films acted in.
29. For each film, list its categories and actors (film title + aggregated category names + aggregated actor names).
30. For each customer, list their name and all films they ever rented (distinct film titles).

---

## 🧠 Advanced

**Focus:** Complex queries, subqueries, CTEs, and window functions

These problems require advanced SQL techniques including analytical functions and complex data transformations.

1. Find the film(s) with the longest running time.
2. Find the most recent payment date for each customer.
3. For each customer, find the time difference between their first rental and last rental.
4. Use a window function to rank films by number of rentals, and return the top 10.
5. Use a window function to rank customers by total spending, top 10.
6. For each category, find the average number of rentals per film in that category.
7. Find the category with highest average rental per film.
8. For each store, find the average rental duration of films rented from that store.
9. Find films that became available (inventory) in more than one store.
10. For each film, find how many distinct stores have its copies in inventory.
11. List customers who have rented films from every category (customers whose rented films cover all categories).
12. Find customers who watched only films from a single category (and list that category).
13. Find films which have both 'Action' and 'Comedy' categories (multi-category films).
14. For each month, find the number of new customers (by first rental date).
15. For each year, find total payments and compare with previous year (year-over-year growth).
16. For each film, compute its revenue: sum of payments for its rentals.
17. List top 5 films by revenue.
18. For each store, compute total revenue generated from rentals originating from that store.
19. List customers who have overdue rentals (rental_date + rental duration > today and no return_date).
20. Identify films that are never rented in last 1 year (or arbitrary period).
21. Find the staff member who processed the most payments.
22. For each city, count how many customers live in that city.
23. For each country, total number of customers.
24. For each city, total rentals by customers from that city.
25. For each country, total rental revenue from customers in that country.
26. For each film rating (e.g., G, PG, R), compute average film length.
27. For each rating, compute total number of rentals.
28. Find the average payment amount grouped by store.
29. For each customer, list categories of films they prefer (most rented categories).
30. For each store, list top 5 most rented films.

---

## 🚀 Challenging / Bonus

**Focus:** Advanced logic, PL/pgSQL, views, recursive queries, analytics, and edge cases

These problems involve creating database objects, stored procedures, and handling complex business logic.

1. Create a view `customer_rental_summary` that, for each customer, shows: total rentals, total payments, first rental date, last rental date.
2. Create a view `film_popularity` counting rentals & revenue per film.
3. Write a function (or stored procedure) that given a `customer_id`, returns all film titles they have rented along with their rental dates.
4. Write a function that given a `film_id`, returns how many copies (inventory) are available across all stores.
5. Write a query to find "lost rentals": rentals older than 60 days and not yet returned.
6. Write a recursive query that finds customers who have referred other customers (assuming a referral table exists).
7. Write a query that for each category shows a breakdown of films by rating (how many G / PG / R etc. per category).
8. Write a query that detects duplicate customers (based on same name + address + phone).
9. Write a query that exports a monthly revenue report (year-month, store_id, total_revenue, total_rentals, average rental duration).
10. Add a temporary table `late_return_summary` summarizing customers who return late more than 3 times.
11. Write a query (or view) that shows top 5 customers by loyalty: number of rentals + total payments + distinct categories they watched.
12. Write a query to find films that haven't been rented in the last 6 months but still have inventory.
13. Write a query to find films with the highest ratio of rentals to inventory (popular films relative to copies).
14. Write a trigger (in PL/pgSQL) that logs to a separate table whenever a payment over a certain threshold (e.g., amount > 20) is made.
15. Write a stored procedure to restock inventory: for any film whose total inventory across stores falls below a given threshold, insert new inventory rows.

---

**Happy Querying! 🎬**
