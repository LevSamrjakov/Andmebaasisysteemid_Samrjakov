CREATE DATABASE Transaktsioonid2IKTpv25_1;

USE Transaktsioonid2IKTpv25_1;

-- Osa 1.
CREATE TABLE tblMailingAddress(
AddressId INT NOT NULL PRIMARY KEY,
EmployeeNumber INT,
HouseNumber NVARCHAR(50),
StreetAddress NVARCHAR(50),
City NVARCHAR(10),
PostalCode NVARCHAR(50));

INSERT INTO tblMailingAddress VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

CREATE TABLE tblPhysicalAddress(
AddressId INT NOT NULL Primary Key, 
EmployeeNumber INT, 
HouseNumber NVARCHAR(50), 
StreetAddress NVARCHAR(50),
City NVARCHAR(10),
PostalCode NVARCHAR(50));

INSERT INTO tblPhysicalAddress VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW')

CREATE PROCEDURE spUpdateAadress
AS
BEGIN
 BEGIN TRY
  BEGIN TRANSACTION
   UPDATE tblMailingAddress SET City = 'LONDON' 
   WHERE AddressId = 1 and EmployeeNumber = 101
   
   UPDATE tblPhysicalAddress SET City = 'LONDON' 
   WHERE AddressId = 1 and EmployeeNumber = 101
  COMMIT TRANSACTION
 END TRY
 BEGIN CATCH
  ROLLBACK TRANSACTION
 END CATCH
END

ALTER PROCEDURE spUpdateAadress
AS
BEGIN
 BEGIN TRY
  BEGIN TRANSACTION
   UPDATE tblMailingAddress SET City = 'LONDON12' 
   WHERE AddressId = 1 and EmployeeNumber = 101
   
   UPDATE tblPhysicalAddress SET City = 'LONDON LONDON' 
   WHERE AddressId = 1 and EmployeeNumber = 101
  COMMIT TRANSACTION
 END TRY
 BEGIN CATCH
  ROLLBACK TRANSACTION
 END CATCH
END

SELECT * FROM tblPhysicalAddress, 
tblMailingAddress;

EXEC spUpdateAadress;

SELECT * FROM tblPhysicalAddress, 
tblMailingAddress;

-- Osa 2
CREATE TABLE Pangakontod (
    KontoID INT IDENTITY(1,1) PRIMARY KEY,
    Omanik NVARCHAR(100) NOT NULL,
    KontoNumber NVARCHAR(30) NOT NULL,
    Saldo DECIMAL(18,2)
);

INSERT INTO Pangakontod(Omanik, KontoNumber, Saldo)
VALUES
('Mari Tamm', 'EE123456789', 1500.00),
('Jaan Saar', 'EE987654321', 2500.00);
