/******************************************************************************
NAME: EC_IT143_6.2_fwf_s4_BT.sql

PURPOSE:
Research and test solution.

NOTES:
https://learn.microsoft.com/en-us/sql/t-sql/functions/left-transact-sql

******************************************************************************/

SELECT
    ContactName,
    LEFT(ContactName,
         CHARINDEX(' ',ContactName)-1) AS first_name
FROM dbo.t_w3_schools_customers;