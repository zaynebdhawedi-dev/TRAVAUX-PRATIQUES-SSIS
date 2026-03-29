-- First reset the staging tables
USE Staging
GO

TRUNCATE TABLE dbo.EmployeeInserts
GO
TRUNCATE TABLE dbo.EmployeeUpdates
GO
TRUNCATE TABLE dbo.EmployeeDeletes
GO

-- Now make changes to employee data
USE HumanResources
GO

DECLARE @maxEmployeeID int
SELECT @maxEmployeeID = MAX(EmployeeID) FROM dbo.Employee

INSERT INTO dbo.Employee
VALUES (@maxEmployeeID + 1,
		'Jeff',
		'Price',
		'Jeffp@adventure-works.com',
		'Sales Representative',
		GETDATE())
GO

UPDATE dbo.Employee
SET Title = 'Sales Manager'
WHERE EmployeeID = 281
GO

DELETE dbo.Employee
WHERE EmployeeID = 273
GO

