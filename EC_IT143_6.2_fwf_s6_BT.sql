/******************************************************************************
NAME: EC_IT143_6.2_fw**s6_BT.sql

PURPOSE:
Compare UDF r**ults to ad hoc query.

******************************************************************************/
SELECT
    ContactName,

    LEFT(ContactName,
         CHARINDEX(' ', ContactName) - 1)
         AS adhoc_result,

    dbo.fn_first_name(ContactName)
         AS udf_result

FROM dbo.t_w3_schools_customers;