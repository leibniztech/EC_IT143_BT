/*
****************************************************************************************
NAME:       simpsons.sql
PURPOSE:    Answer business questions for the MyFC community dataset.

MODIFICATION LOG:

Ver     Date         Author                    Description
-----   ----------   ----------------------    -----------------------------------------
1.0     12/02/2026   Beni-sege T. Boubote      Initial script

RUNTIME:
Xm Xs

NOTES:
This script contains answers to business questions related to the simpsons
community dataset. Questions created by other students are credited to
their original authors.
****************************************************************************************
*/

-- Q1: How many transactions exist for each spending category?
-- Author: Godspower Okonkwo

-- A1: The original question asked how many people existed for each
-- PersonType. In the Simpsons dataset, this query counts the number
-- of transactions in each spending category.

SELECT
    Category,
    COUNT(*) AS TransactionCount
FROM dbo.Planet_Express
GROUP BY Category
ORDER BY TransactionCount DESC;

-- Q2: Which five card members spent the most money?
-- Author: Beni-sege T. Boubote
 
-- A2: This query calculates total spending by card member and
-- returns the top five spenders.
 
SELECT TOP 5
Card_Member,
SUM(Amount) AS TotalSpent
FROM dbo.Planet_Express
GROUP BY Card_Member
ORDER BY TotalSpent DESC;


-- Q3: Which spending categories account for the highest total spending?
-- Author: Beni-sege T. Boubote

-- A3: This query summarizes spending by category and identifies
-- the categories with the largest total amounts.

SELECT
    Category,
    SUM(Amount) AS TotalCategorySpending
FROM dbo.Planet_Express
GROUP BY Category
ORDER BY TotalCategorySpending DESC;

-- Q4: What are the ten largest individual transactions?
-- Author: Beni-sege T. Boubote

-- A4: This query displays the ten highest transaction amounts
-- along with the card member and transaction description.

SELECT TOP 10
    Card_Member,
    [Date],
    Description,
    Amount,
    Category
FROM dbo.Planet_Express
ORDER BY Amount DESC;