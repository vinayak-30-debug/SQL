SELECT count(customers.customerid)
FROM customers
WHERE (state = 'OR' OR state = 'NY') AND gender = 'F';


SELECT count(customers)
FROM customers
WHERE NOT age = 55;