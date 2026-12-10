/******************************************************************************
NAME: EC_IT143_6.2_fwt_s3_BT.sql

PURPOSE:
Research solution.

NOTES:
https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql

******************************************************************************/

-- Q1: How do I track when a record was last modified?

-- A1:
-- Research indicates that an AFTER UPDATE trigger can be used
-- to automatically perform an action whenever a record is updated.
-- The trigger can update a LastModifiedDate column using GETDATE().

-- Test the function used by the trigger.

SELECT GETDATE() AS CurrentDateTime;