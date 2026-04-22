
drop table if exists zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
avaiableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOFStock BOOLEAN,
quantity INTEGER
);
--------data exploration------
SELECT COUNT(*) FROM zepto;

---sample data-
SELECT * FROM zepto
LIMIT 10;

----null values---
SELECT * FROM Zepto 
WHERE name IS NULL
OR 
category IS NULL
OR 
mrp IS NULL
OR 
discountpercent IS NULL
OR
discountedsellingprice IS NULL
OR 
weightINGms IS NULL
OR 
avaiableQuantity IS NULL
OR 
outOfStock IS NULL 
OR 
quantity IS NULL;

----different product categories---
SELECT DISTINCT category 
FROM zepto 
ORDER BY category;

---products in stock vs out of stock--
SELECT outOfStock, COUNT(sku_id)
FROM zepto
GROUP BY outOfStock;

---product names present_multiple times 
SELECT name,COUNT(sku_id) as "Number of SKUS"
FROM zepto 
GROUP BY name 
HAVING count (sku_id) > 1
ORDER BY count(sku_id) DESC;


---Data cleaning---

-----products with price=0
SELECT * FROM zepto 
WHERE mrp = 0 OR discountedSellingPrice = 0;

DELETE FROM zepto 
WHERE mrp = 0;

----convert paise to rupees 
UPDATE zepto 
SET mrp= mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

SELECT mrp,discountedSellingPrice FROM zepto

--Q1. Find the top 10 best-value products based on the discount percentage 
SELECT DISTINCT name,mrp, discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

--Q2.What are the Products with High MRP but Out of Stock
SELECT DISTINCT name,mrp, outOfStock
FROM Zepto 
WHERE outOfStock = TRUE 
ORDER BY mrp DESC;

--Q3. Calculate Estimated Revenue For each Category 
SELECT category,
SUM(discountedSellingPrice * avaiableQuantity)AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

--Q4. Find all products where MRP is greater than 500 and discount is less than 10%
SELECT DISTINCT name,mrp,discountpercent
FROM zepto
WHERE mrp > 500 AND discountpercent <10
ORDER BY mrp DESC,discountPercent DESC;

--Q5. Identify thre top 5 categories offereing the highest average discount percentage
SELECT 
    category,
    ROUND(AVG(discountPercent), 2) AS avg_discount
FROM zepto 
WHERE discountPercent IS NOT NULL
GROUP BY category 
ORDER BY avg_discount DESC
LIMIT 5;

--Q6. Find the price per gram for products above 100g and sort_by best value
SELECT DISTINCT name, weightInGms, discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms,2) AS price_per_gram
FROM zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram;

--Q7. Group the products into categories like LOW,MEDIUM,BULK
SELECT DISTINCT 
    name, 
    weightInGms,
    CASE 
        WHEN weightInGms < 1000 THEN 'Low'
        WHEN weightInGms < 5000 THEN 'Medium'
        ELSE 'Bulk'
    END AS weight_category
FROM zepto;
--Q8. What is the Total Inventory Weight Per Category
SELECT 
    category,
    SUM(weightInGms * avaiableQuantity) AS total_weight
FROM zepto
WHERE weightInGms IS NOT NULL 
AND avaiableQuantity IS NOT NULL
GROUP BY category
ORDER BY total_weight DESC;

ALTER TABLE zepto
RENAME COLUMN avaiableQuantity TO availableQuantity;


