USE AWDataWarehouse
GO

-- Create DimGeography Table
CREATE TABLE [dbo].[DimGeography](
	[GeographyKey] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY NONCLUSTERED,
	[City] [nvarchar](30) NULL,
	[StateProvinceName] [nvarchar](50) NULL,
	[CountryRegionCode] [nvarchar](3) NULL,
	[CountryRegionName] [nvarchar](50) NULL,
	[PostalCode] [nvarchar](15) NULL,
 ) 

GO

-- Modify DimReseller table to remove geography hierarchy columns and add foreign key to DimGeography
ALTER TABLE [dbo].DimReseller
DROP
	COLUMN City, 
	COLUMN [StateProvinceName],
	COLUMN [CountryRegionCode],
	COLUMN [CountryRegionName],
	COLUMN [PostalCode]

GO

ALTER TABLE [dbo].DimReseller
ADD GeographyKey int NOT NULL REFERENCES [dbo].DimGeography(GeographyKey)
GO

-- Modify DimCustomer table to remove geography hierarchy columns and add foreign key to DimGeography
ALTER TABLE [dbo].DimCustomer
DROP
	COLUMN City, 
	COLUMN [StateProvinceName],
	COLUMN [CountryRegionCode],
	COLUMN [CountryRegionName],
	COLUMN [PostalCode]

GO

ALTER TABLE [dbo].DimCustomer
ADD GeographyKey int NOT NULL REFERENCES [dbo].DimGeography(GeographyKey)
GO