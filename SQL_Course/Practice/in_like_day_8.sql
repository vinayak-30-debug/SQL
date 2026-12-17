--Day8
/*
* DB: Store
* Table: orders
* Question: How many orders were made by customer 7888, 1082, 12808, 9623
*/

SELECT count(*)
FROM orders
WHERE customerid IN (7888,1082,12808,9623);


/*
* DB: Store
* Table: customers
* Question: How many people's zipcode have a 2 in it?.
* Expected output: 4211 
*/

SELECT count(zip)
FROM customers
WHERE zip::TEXT LIKE '%2%';

/*
* DB: Store
* Table: customers
* Question: How many people's zipcode start with 2 with the 3rd character being a 1.
* Expected output: 109 
*/

SELECT count(zip)
FROM customers 
WHERE zip::TEXT LIKE '2_1%';


/*
* DB: Store
* Table: customers
* Question: Which states have phone numbers starting with 302?
* Replace null values with "No State"                                                  
* Expected output: https://imgur.com/AVe6G4c
*/

SELECT COALESCE(state,'No State') AS states
FROM customers
WHERE phone::TEXT LIKE '302%';

--Day8
/*
* DB: World
* Table: city
* Question: How many cities are in the district of Zuid-Holland, Noord-Brabant and Utrecht?
*/

SELECT count(*)
FROM city 
WHERE district IN ('Zuid-Holland','Noord-Brabant','Utrecht');

--Day 8
/*
* DB: Employees
* Table: employees
* Question: Find the age of all employees who's name starts with M.
* Sample output: https://imgur.com/vXs4093
* Use EXTRACT (YEAR FROM AGE(birth_date)) we will learn about this in later parts of the course
*/
SELECT emp_no,first_name,EXTRACT (YEAR FROM AGE(birth_date)) AS "age" 
FROM employees
WHERE first_name LIKE 'M%';

/* Question: How many people's name start with A and end with R?
 Expected output: 1846
 */
 SELECT count(first_name)
 FROM employees
 WHERE first_name ILIKE 'A%R';