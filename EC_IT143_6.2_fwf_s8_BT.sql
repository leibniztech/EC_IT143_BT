/******************************************************************************
NAME: **_IT143_6.2_fwf_s8_BT.sql

PURPOSE **Ask next question.

******************************************************************************/

--**1: How do I extract the last name**rom ContactName?

-- A1:
-- Creat another scalar function to return**verything
-- after the first space


CREATE FUNCTION dbo.fn_last_name
(
    @contact_name VARCHAR(100)
)
RETURNS VARCHAR(100)
AS
BEGIN

    RETURN
        RIGHT(
            @contact_name,
            LEN(@contact_name)
            - CHARINDEX(' ', @contact_name)
        );

END;
GO