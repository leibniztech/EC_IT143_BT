/******************************************************************************
NAME: EC_IT143_6.2_fwt_s5_BT.sql

PURPOSE:
Test LastModifiedDate trigger.

******************************************************************************/

UPDATE dbo.t_w3_schools_customers
SET City = 'Kigali'
WHERE CustomerID = 1;

SELECT *
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;