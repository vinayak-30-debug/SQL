--Day 7
--Question: adjust the following query to display the null values as "No Address"
SELECT COALESCE(address2, 'no address2') AS updated_address
FROM customers

/*Question: Fix the following query to apply proper 3VL
SELECT *
FROM customers
WHERE COALESCE(address2, null) IS NOT null;
*/
SELECT *
FROM customers
WHERE address2 IS NOT NULL;

/*
SELECT coalesce(lastName, 'Empty'), * from customers
where (age = null);
*/
SELECT COALESCE(lastName, 'Empty'), * FROM customers
WHERE (age IS NULL);


--Between And
-- Who between the ages of 30 and 50 has an income less than 50 000?
-- (include 30 and 50 in the results)
SELECT *
FROM customers
WHERE (age BETWEEN 30 AND 50) AND income < 50000;

-- What is the average income between the ages of 20 and 50? (Including 20 and 50)
SELECT avg(income)
FROM customers
WHERE age BETWEEN 20 AND 50;
