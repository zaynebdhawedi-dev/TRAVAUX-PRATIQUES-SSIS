USE ResellerSales
GO
-- Obtain the current version. This will be used next time that changes are obtained.
DECLARE @current_version BigInt
DECLARE @previous_version BigInt
SET @current_version = CHANGE_TRACKING_CURRENT_VERSION();

-- Obtain initial data set.
SELECT * FROM Resellers

-- Next time, we'll specify the version we extracted this time
SET @previous_version = @current_version

-- Update a row in the table
UPDATE Resellers
SET ResellerName = REVERSE(ResellerName) WHERE ResellerKey = 1

-- Retrieve the new current version
SET @current_version = CHANGE_TRACKING_CURRENT_VERSION();

-- retrieve the changes
SELECT  @previous_version 'Previously retrieved Version',
	    @current_version 'Current version',
		CT.ResellerKey,
        [ResellerName]
FROM
CHANGETABLE(CHANGES Resellers, @previous_version) CT
INNER JOIN Resellers R ON CT.ResellerKey = r.ResellerKey

--Next time, we need to specify the version we've just retrieved as being the previous version
SET @previous_version = @current_version

-- Update the row again
UPDATE Resellers
SET ResellerName = REVERSE(ResellerName) WHERE ResellerKey = 1

SET @current_version = CHANGE_TRACKING_CURRENT_VERSION();
SELECT  @previous_version 'Previously retrieved Version',
	    @current_version 'Current version',
		CT.ResellerKey,
        [ResellerName]
FROM
CHANGETABLE(CHANGES Resellers, @previous_version) CT
INNER JOIN Resellers R ON CT.ResellerKey = r.ResellerKey
GO
