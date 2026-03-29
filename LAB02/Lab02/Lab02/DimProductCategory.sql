USE AWDataWarehouse
GO


-- IMPLEMENT PRODUCT CATEGORY SNOWFLAKE TO CREATE A NATURAL HIERARCHY

--Create DimProductCategory table
CREATE TABLE [dbo].[DimProductCategory](
	[ProductCategoryKey] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY NONCLUSTERED,
	[ProductCategoryAlternateKey] [int] NOT NULL,
	[ProductCategoryName] [nvarchar](50) NOT NULL
)
GO

-- Create DimProductSubcategory table
CREATE TABLE [dbo].[DimProductSubcategory](
	[ProductSubcategoryKey] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY NONCLUSTERED,
	[ProductSubcategoryAlternateKey] [int] NOT NULL,
	[ProductSubcategoryName] [nvarchar](50) NOT NULL,
	[ProductCategoryKey] [int] NOT NULL REFERENCES [dbo].DimProductCategory(ProductCategoryKey)
)
GO

-- Modify DimProduct table to remove ProductSubcategoryName and ProductCategoryName columns and add foreign key to DimProductSubcategory
ALTER TABLE [dbo].DimProduct
DROP
	COLUMN ProductSubcategoryName, 
	COLUMN ProductCategoryName
GO

ALTER TABLE [dbo].DimProduct
ADD ProductSubcategoryKey int NOT NULL REFERENCES [dbo].DimProductSubcategory(ProductSubcategoryKey)
GO
