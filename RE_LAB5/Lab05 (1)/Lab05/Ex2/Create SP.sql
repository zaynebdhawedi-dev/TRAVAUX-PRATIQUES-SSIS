USE InternetSales
GO

-- Create a stored procedure to return customer changes between two given dates 
CREATE PROCEDURE GetChangedCustomers	
	@StartDate datetime,
	@EndDate datetime
AS
DECLARE @from_lsn binary(10), @to_lsn binary(10);
SET @from_lsn = sys.fn_cdc_map_time_to_lsn('smallest greater than', @StartDate)
SET @to_lsn = sys.fn_cdc_map_time_to_lsn('largest less than or equal', @EndDate)

-- If there have been any transactions in the timeframe, return any changed Customer records
IF @from_lsn IS NOT NULL AND @to_lsn IS NOT NULL
SELECT [CustomerKey]
		  ,[Title]
		  ,[FirstName]
		  ,[MiddleName]
		  ,[LastName]
		  ,[BirthDate]
		  ,[MaritalStatus]
		  ,[Suffix]
		  ,[Gender]
		  ,[EmailAddress]
		  ,[Occupation]
		  ,[HouseOwnerFlag]
		  ,[NumberCarsOwned]
		  ,[AddressLine1]
		  ,[AddressLine2]
		  ,[City]
		  ,[StateProvinceName]
		  ,[CountryRegionCode]
		  ,[CountryRegionName]
		  ,[PostalCode]
		  ,[Phone]
		  ,[CommuteDistance]
	FROM cdc.fn_cdc_get_net_changes_dbo_Customers(@from_lsn, @to_lsn, 'all')
	ORDER BY CustomerKey
ELSE
	-- Otherwise, there have been no transactions at all in the timeframe
	-- so return an empty rowset
	SELECT TOP 0 * FROM Customers
GO


