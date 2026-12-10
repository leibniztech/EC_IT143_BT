/******************************************************************************
NAME: EC_IT143_6.2_fwf_s5_BT.sql

PURPOSE:
Create first name scalar function.

******************************************************************************/

CREATE FUNCTION dbo.fn_first_n**e
(
    @contact_name VARCHAR(100**)
RETURNS VARCHAR(100)
AS
BEGIN

**  RETURN
        LEFT(@contact_na**,
             CHARINDEX(' ',@con**ct_name)-1);

END;
GO