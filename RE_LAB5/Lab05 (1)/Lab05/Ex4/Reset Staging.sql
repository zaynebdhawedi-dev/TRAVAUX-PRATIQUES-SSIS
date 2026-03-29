-- Reset the staging database so we can test the complete ResellerSales package
USE Staging
TRUNCATE TABLE Staging.dbo.ResellerSales
GO
TRUNCATE TABLE Staging.dbo.Resellers
GO

UPDATE Staging.dbo.ExtractLog
SET LastExtract = '1/1/1900', LastVersion = -1
GO

