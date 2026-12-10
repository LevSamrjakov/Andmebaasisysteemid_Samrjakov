-- Task 1 - Check tables and rows count
USE AdventureWorksDW2019; -- Makes us use this database
GO -- ?

SELECT COUNT(*) AS Ridu FROM dbo.DimEmployee; -- Counts amount of rows from dbo.DimEmployee table
-- Totals to 296 rows
SELECT COUNT(*) AS Ridu FROM dbo.ProspectiveBuyer; -- Counts amount of rows from dbo.ProspectiveBuyer table
-- Totals to 2059 rows

SELECT TOP 10 EmployeeKey, FirstName, LastName, Gender, BaseRate, DepartmentName -- Shows top 10 people with following data
FROM dbo.DimEmployee; -- Out of dbo.DimEmployee table
-- Result shows first 10 entries. Starts with Guy Gilbert and ends at Ruth Ellerbrock.

-- Task 2 - Inquiry without index
SELECT EmployeeKey, FirstName, LastName, BaseRate -- Shows following data of people
FROM dbo.DimEmployee -- From dbo.DimEmployee
WHERE BaseRate > 20 AND BaseRate < 40; -- Where these specific parameters are met
-- Totals to 68 rows. Lowest EmployeeKey = 4 (Rob Walters) and highest EmployeeKey = 296 (Lynn Tsoflias)

-- Task 3 - Create index for BaseRate column
CREATE INDEX IX_DimEmployee_BaseRate -- Creates index named IX_DimEmployee_BaseRate
ON dbo.DimEmployee (BaseRate ASC); -- Sorts dbo.DimEmployee table by BaseRate ascending
-- Command ran, task completed.

-- Task 4 - Create an index graphically
-- Results in an error, unable to complete the task.
-- Cannot proceed further, awaiting for teacher's return
