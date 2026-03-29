-- Reset the staging database so we can test the complete InternetSales package
USE Staging
TRUNCATE TABLE Staging.dbo.InternetSales
GO
TRUNCATE TABLE Staging.dbo.Customers
GO

UPDATE Staging.dbo.ExtractLog
SET LastExtract = '1/1/1900'
GO

