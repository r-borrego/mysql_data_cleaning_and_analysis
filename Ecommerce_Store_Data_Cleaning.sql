	-- Data Cleaning --
    

USE ecomm_stuff_copy
;

SELECT *
FROM ecomm_stuff_copy
;


		-- Create duplicate database for manipulating
        

CREATE TABLE staging_ecomm_stuff_copy
LIKE ecomm_stuff_copy
;

SELECT *
FROM staging_ecomm_stuff_copy
;

INSERT staging_ecomm_stuff_copy
SELECT *
FROM ecomm_stuff_copy
;

		-- Removing Duplicates


SELECT *,
ROW_NUMBER() OVER(
PARTITION BY ProductID, ProductName, Category, Price, QuantitySold, Promotion, Discount, Rating, CustomerAge, CustomerGender, CustomerLocation, PurchaseDate) AS row_num
FROM staging_ecomm_stuff_copy
;

WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY ProductID, ProductName, Category, Price, QuantitySold, Promotion, Discount, Rating, CustomerAge, CustomerGender, CustomerLocation, PurchaseDate) AS row_num
FROM staging_ecomm_stuff_copy
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1
;

CREATE TABLE `staging_ecomm_stuff_copy2` (
  `ProductID` int DEFAULT NULL,
  `ProductName` text,
  `Category` text,
  `Price` int DEFAULT NULL,
  `QuantitySold` int DEFAULT NULL,
  `Promotion` text,
  `Discount` int DEFAULT NULL,
  `Rating` text,
  `CustomerAge` int DEFAULT NULL,
  `CustomerGender` text,
  `CustomerLocation` text,
  `PurchaseDate` text,
  `row_num` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT *
FROM staging_ecomm_stuff_copy2
;

INSERT INTO staging_ecomm_stuff_copy2
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY ProductID, ProductName, Category, Price, QuantitySold, Promotion, Discount, Rating, CustomerAge, CustomerGender, CustomerLocation, PurchaseDate) AS row_num
FROM staging_ecomm_stuff_copy
;

SELECT *
FROM staging_ecomm_stuff_copy2
WHERE row_num > 1
;

DELETE
FROM staging_ecomm_stuff_copy2
WHERE row_num > 1
;


		-- Standardizing Data


SELECT *
FROM staging_ecomm_stuff_copy2
;

SELECT DISTINCT ProductName
FROM staging_ecomm_stuff_copy2
ORDER BY ProductName
;

SELECT DISTINCT ProductName, TRIM(ProductName)
FROM staging_ecomm_stuff_copy2
ORDER BY ProductName
;

UPDATE staging_ecomm_stuff_copy2
SET ProductName = TRIM(ProductName)
;

SELECT DISTINCT ProductName
FROM staging_ecomm_stuff_copy2
ORDER BY ProductName
;

SELECT DISTINCT Category
FROM staging_ecomm_stuff_copy2
ORDER BY Category
;

SELECT DISTINCT Price
FROM staging_ecomm_stuff_copy2
ORDER BY Price
;

SELECT DISTINCT QuantitySold
FROM staging_ecomm_stuff_copy2
ORDER BY QuantitySold
;

SELECT DISTINCT Promotion
FROM staging_ecomm_stuff_copy2
ORDER BY Promotion
;

SELECT DISTINCT Discount
FROM staging_ecomm_stuff_copy2
ORDER BY Discount
;

SELECT DISTINCT Rating
FROM staging_ecomm_stuff_copy2
ORDER BY Rating
;

SELECT DISTINCT CustomerAge
FROM staging_ecomm_stuff_copy2
ORDER BY CustomerAge
;

SELECT DISTINCT CustomerGender
FROM staging_ecomm_stuff_copy2
ORDER BY CustomerGender
;

SELECT *
FROM staging_ecomm_stuff_copy2
WHERE CustomerGender LIKE 'F%'
;

UPDATE staging_ecomm_stuff_copy2
SET CustomerGender = 'Female'
WHERE CustomerGender LIKE 'F%'
;

SELECT DISTINCT CustomerGender
FROM staging_ecomm_stuff_copy2
ORDER BY CustomerGender
;

SELECT DISTINCT CustomerLocation
FROM staging_ecomm_stuff_copy2
ORDER BY CustomerLocation
;

SELECT DISTINCT CustomerLocation, TRIM(TRAILING '.' FROM CustomerLocation)
FROM staging_ecomm_stuff_copy2
ORDER BY CustomerLocation
;

UPDATE staging_ecomm_stuff_copy2
SET CustomerLocation = TRIM(TRAILING '.' FROM CustomerLocation)
WHERE CustomerLocation LIKE 'United States%'
;

SELECT DISTINCT CustomerLocation, TRIM(TRAILING '.' FROM CustomerLocation)
FROM staging_ecomm_stuff_copy2
ORDER BY CustomerLocation
;

SELECT DISTINCT PurchaseDate
FROM staging_ecomm_stuff_copy2
ORDER BY PurchaseDate
;

SELECT PurchaseDate,
STR_TO_DATE(PurchaseDate, '%m/%d/%Y')
FROM staging_ecomm_stuff_copy2
;

UPDATE staging_ecomm_stuff_copy2
SET PurchaseDate = STR_TO_DATE(PurchaseDate, '%m/%d/%Y')
;

SELECT PurchaseDate
FROM staging_ecomm_stuff_copy2
;

ALTER TABLE staging_ecomm_stuff_copy2
MODIFY COLUMN PurchaseDate DATE
;

SELECT *
FROM staging_ecomm_stuff_copy2
;


		-- Null/Blank Value Handling
        

SELECT DISTINCT ProductName
FROM staging_ecomm_stuff_copy2
ORDER BY ProductName
;

SELECT DISTINCT Category
FROM staging_ecomm_stuff_copy2
ORDER BY Category
;

SELECT DISTINCT Price
FROM staging_ecomm_stuff_copy2
ORDER BY Price
;

SELECT DISTINCT Price
FROM staging_ecomm_stuff_copy2
ORDER BY Price
;

SELECT DISTINCT QuantitySold
FROM staging_ecomm_stuff_copy2
ORDER BY QuantitySold
;

SELECT DISTINCT QuantitySold
FROM staging_ecomm_stuff_copy2
ORDER BY QuantitySold
;

SELECT DISTINCT Promotion
FROM staging_ecomm_stuff_copy2
ORDER BY Promotion
;

SELECT DISTINCT Discount
FROM staging_ecomm_stuff_copy2
ORDER BY Discount
;

SELECT DISTINCT Rating
FROM staging_ecomm_stuff_copy2
ORDER BY Rating
;

SELECT DISTINCT CustomerAge
FROM staging_ecomm_stuff_copy2
ORDER BY CustomerAge
;

SELECT DISTINCT CustomerGender
FROM staging_ecomm_stuff_copy2
ORDER BY CustomerGender
;

SELECT DISTINCT CustomerLocation
FROM staging_ecomm_stuff_copy2
ORDER BY CustomerLocation
;

SELECT DISTINCT PurchaseDate
FROM staging_ecomm_stuff_copy2
ORDER BY PurchaseDate
;

SELECT *
FROM staging_ecomm_stuff_copy2
WHERE Rating = ''
;

UPDATE staging_ecomm_stuff_copy2
SET Rating = NULL
WHERE Rating = ''
;

SELECT *
FROM staging_ecomm_stuff_copy2
;


		-- Dropping Unnecessary Columns/Rows


ALTER TABLE staging_ecomm_stuff_copy2
DROP COLUMN row_num
;

SELECT *
FROM staging_ecomm_stuff_copy2
;