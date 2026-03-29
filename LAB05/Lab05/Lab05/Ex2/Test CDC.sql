

-- Select all changed customer records between 1/1/1900 and today
-- (there should be none, as we've made no changes since enabling CDC)
USE InternetSales
GO
DECLARE @from_lsn binary(10), @to_lsn binary(10);
SET @from_lsn = sys.fn_cdc_map_time_to_lsn('smallest greater than', '1/1/1900');
SET @to_lsn = sys.fn_cdc_map_time_to_lsn('largest less than or equal', GetDate());
SELECT *
FROM cdc.fn_cdc_get_net_changes_dbo_Customers(@from_lsn, @to_lsn, 'all');



-- Make a change to all customers (to create CDC records)
UPDATE Customers
SET FirstName = REVERSE(FirstName)
GO
UPDATE Customers
SET FirstName = REVERSE(FirstName)
GO


-- Now see the net changes
DECLARE @from_lsn binary(10), @to_lsn binary(10);
SET @from_lsn = sys.fn_cdc_map_time_to_lsn('smallest greater than', '1/1/1900');
SET @to_lsn = sys.fn_cdc_map_time_to_lsn('largest less than or equal', GetDate());
SELECT *
FROM cdc.fn_cdc_get_net_changes_dbo_Customers(@from_lsn, @to_lsn, 'all')
ORDER BY CustomerKey
GO



/*
hedhi eli khedmetmi beha activatio, cdc
-- Assurez-vous que vous êtes dans la base de données 'InternetSales'
USE InternetSales
GO

-- Activer CDC pour la base de données
EXEC sys.sp_cdc_enable_db;
GO

-- Activer CDC pour la table 'Customers' dans le schéma 'dbo'
EXEC sys.sp_cdc_enable_table
    @source_schema = N'dbo',
    @source_name = N'Customers',
    @role_name = NULL;
GO*/