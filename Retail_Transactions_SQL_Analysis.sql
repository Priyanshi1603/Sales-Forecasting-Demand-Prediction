/*====================================================
        SALES FORECASTING & DEMAND PREDICTION
                SQL ANALYSIS
====================================================*/


/*====================================================
  1. SALES PERFORMANCE ANALYSIS
====================================================*/

SELECT
    ROUND(SUM(Total_Cost),2) AS Total_Revenue,
    COUNT(Transaction_ID) AS Total_Transactions,
    SUM(Total_Items) AS Total_Items_Sold,
    ROUND(AVG(Total_Cost),2) AS Average_Order_Value
FROM Retail_Transactions_Dataset$;

--Revenue by Year
SELECT
    YEAR(Date) AS Year,
    ROUND(SUM(Total_Cost),2) AS Total_Revenue
FROM Retail_Transactions_Dataset$
GROUP BY YEAR(Date)
ORDER BY Year;

--Revenue by Month
SELECT
    MONTH(Date) AS Month_Number,
    DATENAME(MONTH, Date) AS Month_Name,
    ROUND(SUM(Total_Cost),2) AS Total_Revenue
FROM Retail_Transactions_Dataset$
GROUP BY
    MONTH(Date),
    DATENAME(MONTH, Date)
ORDER BY Month_Number;

--Revenue by Season
SELECT
    Season,
    ROUND(SUM(Total_Cost),2) AS Revenue
FROM Retail_Transactions_Dataset$
GROUP BY Season
ORDER BY Revenue DESC;

/*====================================================
  2. PRODUCT ANALYSIS
====================================================*/

SELECT TOP 10
    Product,
    ROUND(SUM(Total_Cost),2) AS Revenue
FROM Retail_Transactions_Dataset$
GROUP BY Product
ORDER BY Revenue DESC;

/*====================================================
  3. STORE ANALYSIS
====================================================*/

SELECT
    Store_Type,
    COUNT(Transaction_ID) AS Total_Transactions,
    ROUND(SUM(Total_Cost),2) AS Revenue
FROM Retail_Transactions_Dataset$
GROUP BY Store_Type
ORDER BY Revenue DESC;

/*====================================================
  4. CITY ANALYSIS
====================================================*/

SELECT
    City,
    ROUND(SUM(Total_Cost),2) AS Revenue
FROM Retail_Transactions_Dataset$
GROUP BY City
ORDER BY Revenue DESC;

/*====================================================
  5. PAYMENT METHOD ANALYSIS
====================================================*/

SELECT
    Payment_Method,
    COUNT(*) AS Transactions,
    ROUND(SUM(Total_Cost),2) AS Revenue
FROM Retail_Transactions_Dataset$
GROUP BY Payment_Method
ORDER BY Revenue DESC;

/*====================================================
  6. PROMOTION ANALYSIS
====================================================*/

SELECT
    Promotion,
    COUNT(*) AS Transactions,
    ROUND(SUM(Total_Cost),2) AS Revenue
FROM Retail_Transactions_Dataset$
GROUP BY Promotion
ORDER BY Revenue DESC;

/*====================================================
  7. CUSTOMER CATEGORY ANALYSIS
====================================================*/

SELECT
    Customer_Category,
    COUNT(*) AS Transactions,
    ROUND(SUM(Total_Cost),2) AS Revenue
FROM Retail_Transactions_Dataset$
GROUP BY Customer_Category
ORDER BY Revenue DESC;

--Average Revenue per Store Type
SELECT
    Store_Type,
    ROUND(AVG(Total_Cost),2) AS Average_Revenue
FROM Retail_Transactions_Dataset$
GROUP BY Store_Type
ORDER BY Average_Revenue DESC;

--Average Revenue by Payment Method
SELECT
    Payment_Method,
    ROUND(AVG(Total_Cost),2) AS Average_Order_Value
FROM Retail_Transactions_Dataset$
GROUP BY Payment_Method
ORDER BY Average_Order_Value DESC;

/*====================================================
  8. MONTHLY SALES TREND ANALYSIS
====================================================*/

SELECT
    DATENAME(MONTH, Date) AS Month_Name,
    MONTH(Date) AS Month_Number,
    COUNT(Transaction_ID) AS Total_Transactions,
    ROUND(SUM(Total_Cost),2) AS Revenue
FROM Retail_Transactions_Dataset$
GROUP BY
    MONTH(Date),
    DATENAME(MONTH, Date)
ORDER BY Month_Number;

/*====================================================
  9. CUSTOMER PURCHASE BEHAVIOR
====================================================*/

SELECT
    ROUND(AVG(Total_Items),2) AS Average_Items_Per_Transaction
FROM Retail_Transactions_Dataset$;