/******************************************************************************
NAME: EC_IT143_6.2_fwf_s7BT.sql

PURPOSE:
Verify function returns same values.
******************************************************************************/

WITH cte_test AS
(
    SELECT

        LEFT(ContactName,
             CHARINDEX(' ', ContactName) - 1)
             AS adhoc_result,

        dbo.fn_first_name(ContactName)
             AS udf_result

    FROM dbo.t_w3_schools_customers
)

SELECT *
FROM cte_test;