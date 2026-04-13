SELECT * FROM "E-commerce Dataset";


-- 2. Filter: Show only female customers
SELECT * FROM "E-commerce Dataset"
WHERE field5 = 'Female';

-- 3. Order data by Aging (descending)
SELECT * FROM "E-commerce Dataset"
ORDER BY field3 DESC;

-- 4. Count customers by gender
SELECT field5, COUNT(*) AS total_customers
FROM "E-commerce Dataset"
GROUP BY field5;

-- 5. Count orders by product category
SELECT field8, COUNT(*) AS total_orders
FROM "E-commerce Dataset"
GROUP BY field8;

-- 6. Average aging of customers
SELECT AVG(field3) AS avg_aging
FROM "E-commerce Dataset";

-- 7. Count users by device type
SELECT field6, COUNT(*) AS users
FROM "E-commerce Dataset"
GROUP BY field6;


-- 8. Subquery: Customers with above average aging
SELECT *
FROM "E-commerce Dataset"
WHERE field3 > (
    SELECT AVG(field3) FROM "E-commerce Dataset"
);