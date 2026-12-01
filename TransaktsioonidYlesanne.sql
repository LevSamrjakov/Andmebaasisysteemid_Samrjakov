CREATE DATABASE TransaktsioonidIKTpv25_1;

USE TransaktsioonidIKTpv25_1;

-- Osa 1.

CREATE TABLE tblMailingAddress
(
    AddressId INT NOT NULL PRIMARY KEY,
    EmployeeNumber INT,
    HouseNumber NVARCHAR(50),
    StreetAddress NVARCHAR(50),
    City NVARCHAR(10),
    PostalCode NVARCHAR(50)
);

CREATE TABLE tblPhysicalAddress
(
    AddressId INT NOT NULL PRIMARY KEY,
    EmployeeNumber INT,
    HouseNumber NVARCHAR(50),
    StreetAddress NVARCHAR(50),
    City NVARCHAR(10),
    PostalCode NVARCHAR(50)
);

INSERT INTO tblMailingAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

INSERT INTO tblPhysicalAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

CREATE PROCEDURE spUpdateAddress
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblMailingAddress
        SET City = 'LONDON'
        WHERE EmployeeNumber = 101;

        UPDATE tblPhysicalAddress
        SET City = 'LONDON'
        WHERE EmployeeNumber = 101;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT ERROR_MESSAGE();
    END CATCH
END;
GO

EXEC spUpdateAddress;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

ALTER PROCEDURE spUpdateAddress
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblMailingAddress
        SET City = 'LONDON12'
        WHERE EmployeeNumber = 101;

        UPDATE tblPhysicalAddress
        SET City = 'LONDON LONDON'
        WHERE EmployeeNumber = 101;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT ERROR_MESSAGE();
    END CATCH
END;
GO

EXEC spUpdateAddress;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

UPDATE tblMailingAddress
SET City = 'LONDON12'
WHERE EmployeeNumber = 101;

UPDATE tblPhysicalAddress
SET City = 'LONDON LONDON'
WHERE EmployeeNumber = 101;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;

-- Osa 2.

CREATE TABLE tblArveldusarve
(
    KontoId INT NOT NULL PRIMARY KEY,
    KliendiNr INT,
    Omanik NVARCHAR(30),
    Saldo DECIMAL(10,2) CHECK (Saldo >= 0)
);

CREATE TABLE tblHoiusarve
(
    KontoId INT NOT NULL PRIMARY KEY,
    KliendiNr INT,
    Omanik NVARCHAR(30),
    Saldo DECIMAL(10,2) CHECK (Saldo >= 0)
);

INSERT INTO tblArveldusarve
VALUES (1, 201, 'Mari Maasikas', 500.00);

INSERT INTO tblHoiusarve
VALUES (1, 201, 'Mari Maasikas', 1000.00);

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

CREATE PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve
        SET Saldo = Saldo + 200
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve
        SET Saldo = Saldo - 200
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT ERROR_MESSAGE();
    END CATCH
END;
GO

EXEC spUlekanne;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

ALTER PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve
        SET Saldo = Saldo + 1000
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve
        SET Saldo = Saldo - 1000
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT ERROR_MESSAGE();
    END CATCH
END;
GO

EXEC spUlekanne;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

UPDATE tblHoiusarve
SET Saldo = Saldo + 1000
WHERE KliendiNr = 201;

UPDATE tblArveldusarve
SET Saldo = Saldo - 1000
WHERE KliendiNr = 201;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

ALTER PROCEDURE spUlekanne
    @Summa DECIMAL(10,2)
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblHoiusarve
        SET Saldo = Saldo + @Summa
        WHERE KliendiNr = 201;

        UPDATE tblArveldusarve
        SET Saldo = Saldo - @Summa
        WHERE KliendiNr = 201;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT ERROR_MESSAGE();
    END CATCH
END;
GO

EXEC spUlekanne @Summa = 50;

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;

-- Osa 3.

CREATE TABLE tblLadu
(
    ToodeId INT NOT NULL PRIMARY KEY,
    Toode NVARCHAR(30),
    Kogus INT CHECK (Kogus >= 0),
    Hind DECIMAL(10,2)
);

CREATE TABLE tblTellimus
(
    TellimusId INT NOT NULL PRIMARY KEY,
    ToodeId INT NOT NULL,
    Toode NVARCHAR(30),
    Kogus INT CHECK (Kogus > 0)
);

INSERT INTO tblLadu VALUES
(1, 'Sülearvuti', 10, 800.00),
(2, 'Hiir', 20, 25.00),
(3, 'Klaviatuur', 15, 50.00);

INSERT INTO tblTellimus VALUES
(1, 1, 'Sülearvuti', 1),
(2, 2, 'Hiir', 2),
(3, 3, 'Klaviatuur', 1);

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;

CREATE PROCEDURE spUusTellimus
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblLadu
        SET Kogus = Kogus - 2
        WHERE ToodeId = 1;

        UPDATE tblTellimus
        SET Kogus = Kogus + 2
        WHERE TellimusId = 1;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT ERROR_MESSAGE();
    END CATCH
END;
GO

EXEC spUusTellimus;

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;

ALTER PROCEDURE spUusTellimus
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblLadu
        SET Kogus = Kogus - 100
        WHERE ToodeId = 1;

        UPDATE tblTellimus
        SET Kogus = Kogus + 100
        WHERE TellimusId = 1;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT ERROR_MESSAGE();
    END CATCH
END;
GO

EXEC spUusTellimus;

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;

ALTER PROCEDURE spUusTellimus
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE tblLadu
        SET Kogus = Kogus - 100
        WHERE ToodeId = 1;

        UPDATE tblTellimus
        SET Kogus = Kogus + 100
        WHERE TellimusId = 1;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        PRINT 'An error occurred: ' + ERROR_MESSAGE();
    END CATCH
END;
GO

EXEC spUusTellimus;

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;
