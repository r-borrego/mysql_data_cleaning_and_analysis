	-- Exploratory Data Analysis --


USE ecomm_stuff_copy
;

SELECT *
FROM staging_ecomm_stuff_copy2
;

		-- Item Sales Performance


SELECT MAX(QuantitySold)
FROM staging_ecomm_stuff_copy2
;

SELECT *
FROM staging_ecomm_stuff_copy2
WHERE QuantitySold = 99
;

SELECT *
FROM staging_ecomm_stuff_copy2
WHERE QuantitySold = 99
ORDER BY Price DESC
;

SELECT ProductName, SUM(QuantitySold) AS Total_Sold
FROM staging_ecomm_stuff_copy2
GROUP BY ProductName
ORDER BY Total_Sold DESC
;

SELECT ProductName, SUM(Price * QuantitySold) AS Total_Amount
FROM staging_ecomm_stuff_copy2
GROUP BY ProductName
ORDER BY Total_Amount DESC
;

SELECT Category, SUM(Price * QuantitySold) AS Total_Amount
FROM staging_ecomm_stuff_copy2
GROUP BY Category
ORDER BY Total_Amount DESC
;

SELECT ProductName, AVG(Discount)
FROM staging_ecomm_stuff_copy2
GROUP BY ProductName
ORDER BY AVG(Discount) DESC
;

SELECT Category, AVG(Discount)
FROM staging_ecomm_stuff_copy2
GROUP BY Category
ORDER BY AVG(Discount) DESC
;

		-- Customer Feedback


SELECT ProductName, AVG(Rating)
FROM staging_ecomm_stuff_copy2
GROUP BY ProductName
ORDER BY AVG(Rating) DESC
;

SELECT Category, AVG(Rating)
FROM staging_ecomm_stuff_copy2
GROUP BY Category
ORDER BY AVG(Rating) DESC
;

		-- Customer Exploration


SELECT ProductName, AVG(CustomerAge)
FROM staging_ecomm_stuff_copy2
GROUP BY ProductName
ORDER BY AVG(CustomerAge) DESC
;

SELECT Category, AVG(CustomerAge)
FROM staging_ecomm_stuff_copy2
GROUP BY Category
ORDER BY AVG(CustomerAge) DESC
;

SELECT ProductName, SUM(CustomerGender = 'Female') AS Female_Customers, SUM(CustomerGender = 'Male') AS Male_Customers
FROM staging_ecomm_stuff_copy2
GROUP BY ProductName
ORDER BY ProductName ASC
;

SELECT ProductName, SUM(CustomerGender = 'Female') AS Female_Customers
FROM staging_ecomm_stuff_copy2
GROUP BY ProductName
ORDER BY Female_Customers DESC
;

SELECT ProductName, SUM(CustomerGender = 'Male') AS Male_Customers
FROM staging_ecomm_stuff_copy2
GROUP BY ProductName
ORDER BY Male_Customers DESC
;

SELECT *
FROM staging_ecomm_stuff_copy2
;
