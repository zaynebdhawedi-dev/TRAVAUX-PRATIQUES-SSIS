-- Create Internet Customer dimension table
USE [AWDataWarehouse]
GO

-- Create Internet Sales fact table
CREATE TABLE [dbo].[FactInternetSales](
	[ProductKey] [int] NOT NULL REFERENCES [dbo].[DimProduct] ([ProductKey]),
	[CustomerKey] [int] NOT NULL REFERENCES [dbo].[DimCustomer] ([CustomerKey]),
	[SalesOrderNumber] [nvarchar](20) NOT NULL,
	[SalesOrderLineNumber] [tinyint] NOT NULL,
	[OrderQuantity] [smallint] NOT NULL,
	[UnitPrice] [money] NOT NULL,
	[SalesAmount] [money] NOT NULL,
	[OrderDate] [datetime] NULL,
	[ShipDate] [datetime] NULL,
	[PaymentType] [nvarchar](15) NULL,
	 CONSTRAINT [PK_FactInternetSales] PRIMARY KEY NONCLUSTERED 
	(
		[ProductKey] ASC,
		[CustomerKey] ASC,
		[SalesOrderNumber] ASC,
		[SalesOrderLineNumber] ASC
	)
) 

GO

