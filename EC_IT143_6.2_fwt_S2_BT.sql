/******************************************************************************
NAME: EC_IT143_6.2_fwt_s2_BT.sql

PURPOSE:
Begin creating an answer.

******************************************************************************/

-- Q1: How do I track when a record was last modified?

-- A1:
-- I believe an AFTER UPDATE trigger can automatically
-- record the date and time whenever a row is changed.
-- The trigger should update a LastModifiedDate column
-- using the GETDATE() function each time an UPDATE occurs.

-- Next Step:
-- Research how to create an AFTER UPDATE trigger in SQL Serv