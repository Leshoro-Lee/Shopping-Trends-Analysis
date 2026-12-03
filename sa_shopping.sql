CREATE DATABASE shoppingDB;
USE shoppingDB;

-- renaming the coulumns so that they dont have spaces
USE shoppingDB;
ALTER TABLE sa_shopping RENAME COLUMN `Customer ID` TO Customer_ID;
ALTER TABLE sa_shopping RENAME COLUMN `Item Purchased` TO Item_Purchased;
ALTER TABLE sa_shopping RENAME COLUMN `Purchase Amount` TO Purchase_Amount;
ALTER TABLE sa_shopping RENAME COLUMN `Purchase Amount (USD)` TO Purchase_Amount_USD;
ALTER TABLE sa_shopping RENAME COLUMN `Review Rating` TO Review_Rating;
ALTER TABLE sa_shopping RENAME COLUMN `Subscription Status` TO Subscription_Status;
ALTER TABLE sa_shopping RENAME COLUMN `Shipping Type` TO Shipping_Type;
ALTER TABLE sa_shopping RENAME COLUMN `Discount Applied` TO Discount_Applied;
ALTER TABLE sa_shopping RENAME COLUMN `Promo Code Used` TO Promo_Code_Used;
ALTER TABLE sa_shopping RENAME COLUMN `Previous Purchases` TO Previous_Purchases;
ALTER TABLE sa_shopping RENAME COLUMN `Payment Method` TO Payment_Method;
ALTER TABLE sa_shopping RENAME COLUMN `Frequency of Purchases` TO Frequency_of_Purchases;
ALTER TABLE sa_shopping RENAME COLUMN `Age Group` TO Age_Group;
ALTER TABLE sa_shopping RENAME COLUMN `Payment Category` TO Payment_Category;

-- Query 1 - Total
SELECT COUNT(*) AS Total_Customers,
SUM(Purchase_Amount) AS Total_Sales
FROM sa_shopping;

-- Query 2 - Province
SELECT Province, COUNT(*) AS Customers,
SUM(Purchase_Amount) AS Total_Sales
FROM sa_shopping
GROUP BY Province
ORDER BY Total_Sales DESC;

-- Query 3 -Category
SELECT Category, COUNT(*) AS Customers,
SUM(Purchase_Amount) AS Total_Sales
FROM sa_shopping
GROUP BY Category
ORDER BY Total_Sales DESC;

 -- Query 4 PAYMENT Category
SELECT Payment_Category, COUNT(*) AS Customers,
SUM(Purchase_Amount) AS Total_Sales
FROM sa_shopping
GROUP BY Payment_Category
ORDER BY Total_Sales DESC;

-- Query 5 Age Group
SELECT Age_Group, COUNT(*) AS Customers,
SUM(Purchase_Amount) AS Total_Sales
FROM sa_shopping
GROUP BY Age_Group
ORDER BY Total_Sales DESC;

