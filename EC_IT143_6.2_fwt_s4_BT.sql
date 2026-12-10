/******************************************************************************
NAME: EC_IT143_6.2_fwt_s4_BT.sql

PURPOSE:
Create LastModifiedDate trigger.

******************************************************************************/

CREATE TRIGGER trg_last_modified_date
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN

    SET NOCOUNT ON;

    UPDATE c
    SET LastModifiedDate = GETDATE()
    FROM dbo.t_w3_schools_customers c
    INNER JOIN inserted i
        ON c.CustomerID = i.CustomerID;

END;
GO