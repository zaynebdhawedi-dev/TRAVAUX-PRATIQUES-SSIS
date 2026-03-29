-- Enable change tracking in the ResellerSales database
use master
GO
ALTER DATABASE ResellerSales
SET CHANGE_TRACKING = ON
	(CHANGE_RETENTION = 7 DAYS, AUTO_CLEANUP = ON)
GO

USE ResellerSales
GO

-- Enable change tracking on the Resellers table
ALTER TABLE Resellers
ENABLE CHANGE_TRACKING
WITH (TRACK_COLUMNS_UPDATED = OFF)
GO

