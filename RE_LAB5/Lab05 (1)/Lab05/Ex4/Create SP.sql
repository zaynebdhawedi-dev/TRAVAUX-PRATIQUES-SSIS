-- Enable Snapshot Transactions to ensure consistency
USE master
GO
ALTER DATABASE ResellerSales
SET ALLOW_SNAPSHOT_ISOLATION ON
GO

-- Create a stored procedure to return all resellers that have changed since the previous extract
USE ResellerSales
GO
CREATE PROCEDURE GetChangedResellers @LastVersion BigInt OUTPUT
AS
	SET TRANSACTION ISOLATION LEVEL SNAPSHOT
	DECLARE @CurrentVersion BigInt
	SET @CurrentVersion = CHANGE_TRACKING_CURRENT_VERSION();
	IF @Lastversion = -1
	BEGIN
		SELECT ResellerKey,
			   [Phone]
			  ,[BusinessType]
			  ,[ResellerName]
			  ,[NumberEmployees]
			  ,[AddressLine1]
			  ,[AddressLine2]
			  ,[City]
			  ,[StateProvinceName]
			  ,[CountryRegionCode]
			  ,[CountryRegionName]
			  ,[PostalCode]
			  ,[YearOpened]
		FROM Resellers
	END
	ELSE
	BEGIN
		SELECT  R.ResellerKey,
				R.[Phone]
			  ,R.[BusinessType]
			  ,R.[ResellerName]
			  ,R.[NumberEmployees]
			  ,R.[AddressLine1]
			  ,R.[AddressLine2]
			  ,R.[City]
			  ,R.[StateProvinceName]
			  ,R.[CountryRegionCode]
			  ,R.[CountryRegionName]
			  ,R.[PostalCode]
			  ,R.[YearOpened]
				FROM
				 CHANGETABLE(CHANGES Resellers, @LastVersion) CT
				 INNER JOIN Resellers R ON CT.ResellerKey = r.ResellerKey
	END
	SET @LastVersion = @CurrentVersion
	SET TRANSACTION ISOLATION LEVEL READ COMMITTED
GO
