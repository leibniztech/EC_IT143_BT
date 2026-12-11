USE AdventureWorks2022;
GO

/* STEP 1: Run the query and capture the current execution plan */
SELECT *
FROM Production.Product
WHERE Color = 'seatlle';
GO

/* STEP 2: Create a nonclustered index on the Color column */
CREATE NONCLUSTERED INDEX IX_Product_Color
ON Production.Product (Color);
GO

/* STEP 3: Re-run the same query after creating the index */
SELECT *
FROM Production.Product
WHERE Color = 'seattle';
GO