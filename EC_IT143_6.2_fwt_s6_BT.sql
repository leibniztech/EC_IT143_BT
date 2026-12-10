/******************************************************************************
NAME: EC_IT143_6.2_fwt_s6_BT.sql

PURPOSE:
Ask the next question.

******************************************************************************/

-- Q1: How do I set the LastModifiedBy field to the server user?

-- A1:
-- I can use an AFTER UPDATE trigger and the SUSER_NAME()
-- function to automatically store the SQL Server user who
-- modified the record.