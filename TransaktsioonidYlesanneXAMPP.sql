CREATE DATABASE IF NOT EXISTS TransaktsioonidIKTpv25_1;

USE TransaktsioonidIKTpv25_1;


SET SESSION sql_mode = CONCAT(@@sql_mode, ',STRICT_TRANS_TABLES');


CREATE TABLE tblMailingAddress
(
    AddressId INT NOT NULL PRIMARY KEY,
    EmployeeNumber INT,
    HouseNumber VARCHAR(50),
    StreetAddress VARCHAR(50),
    City VARCHAR(10),
    PostalCode VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE tblPhysicalAddress
(
    AddressId INT NOT NULL PRIMARY KEY,
    EmployeeNumber INT,
    HouseNumber VARCHAR(50),
    StreetAddress VARCHAR(50),
    City VARCHAR(10),
    PostalCode VARCHAR(50)
) ENGINE=InnoDB;

INSERT INTO tblMailingAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

INSERT INTO tblPhysicalAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;


DELIMITER //

CREATE PROCEDURE spUpdateAddress()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction failed. Changes rolled back.' AS ErrorMessage;
    END;

    START TRANSACTION;

    UPDATE tblMailingAddress
    SET City = 'LONDON'
    WHERE EmployeeNumber = 101;

    UPDATE tblPhysicalAddress
    SET City = 'LONDON'
    WHERE EmployeeNumber = 101;

    COMMIT;
END //

DELIMITER ;

CALL spUpdateAddress();

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;


DROP PROCEDURE IF EXISTS spUpdateAddress;

DELIMITER //

CREATE PROCEDURE spUpdateAddress()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction failed. Changes rolled back.' AS ErrorMessage;
    END;

    START TRANSACTION;

    UPDATE tblMailingAddress
    SET City = 'LONDON12'
    WHERE EmployeeNumber = 101;

    UPDATE tblPhysicalAddress
    SET City = 'LONDON LONDON'
    WHERE EmployeeNumber = 101;

    COMMIT;
END //

DELIMITER ;

CALL spUpdateAddress();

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


CREATE TABLE tblArveldusarve
(
    KontoId INT NOT NULL PRIMARY KEY,
    KliendiNr INT,
    Omanik VARCHAR(30),
    Saldo DECIMAL(10,2) CHECK (Saldo >= 0)
) ENGINE=InnoDB;

CREATE TABLE tblHoiusarve
(
    KontoId INT NOT NULL PRIMARY KEY,
    KliendiNr INT,
    Omanik VARCHAR(30),
    Saldo DECIMAL(10,2) CHECK (Saldo >= 0)
) ENGINE=InnoDB;

INSERT INTO tblArveldusarve
VALUES (1, 201, 'Mari Maasikas', 500.00);

INSERT INTO tblHoiusarve
VALUES (1, 201, 'Mari Maasikas', 1000.00);

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;


DELIMITER //

CREATE PROCEDURE spUlekanne()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transfer failed. Changes rolled back.' AS ErrorMessage;
    END;

    START TRANSACTION;

    UPDATE tblHoiusarve
    SET Saldo = Saldo + 200
    WHERE KliendiNr = 201;

    UPDATE tblArveldusarve
    SET Saldo = Saldo - 200
    WHERE KliendiNr = 201;

    COMMIT;
END //

DELIMITER ;

CALL spUlekanne();

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;


DROP PROCEDURE IF EXISTS spUlekanne;

DELIMITER //

CREATE PROCEDURE spUlekanne()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transfer failed. Changes rolled back.' AS ErrorMessage;
    END;

    START TRANSACTION;

    UPDATE tblHoiusarve
    SET Saldo = Saldo + 1000
    WHERE KliendiNr = 201;

    UPDATE tblArveldusarve
    SET Saldo = Saldo - 1000
    WHERE KliendiNr = 201;

    COMMIT;
END //

DELIMITER ;

CALL spUlekanne();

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


DROP PROCEDURE IF EXISTS spUlekanne;

DELIMITER //

CREATE PROCEDURE spUlekanne(IN Summa DECIMAL(10,2))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transfer failed. Changes rolled back.' AS ErrorMessage;
    END;

    START TRANSACTION;

    UPDATE tblHoiusarve
    SET Saldo = Saldo + Summa
    WHERE KliendiNr = 201;

    UPDATE tblArveldusarve
    SET Saldo = Saldo - Summa
    WHERE KliendiNr = 201;

    COMMIT;
END //

DELIMITER ;


UPDATE tblArveldusarve
SET Saldo = 300.00
WHERE KliendiNr = 201;

UPDATE tblHoiusarve
SET Saldo = 1200.00
WHERE KliendiNr = 201;

CALL spUlekanne(50);

SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;


CREATE TABLE tblLadu
(
    ToodeId INT NOT NULL PRIMARY KEY,
    Toode VARCHAR(30),
    Kogus INT CHECK (Kogus >= 0),
    Hind DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE tblTellimus
(
    TellimusId INT NOT NULL PRIMARY KEY,
    ToodeId INT NOT NULL,
    Toode VARCHAR(30),
    Kogus INT CHECK (Kogus > 0)
) ENGINE=InnoDB;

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


DELIMITER //

CREATE PROCEDURE spUusTellimus()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction failed. Changes rolled back.' AS ErrorMessage;
    END;

    START TRANSACTION;

    UPDATE tblLadu
    SET Kogus = Kogus - 2
    WHERE ToodeId = 1;

    UPDATE tblTellimus
    SET Kogus = Kogus + 2
    WHERE TellimusId = 1;

    COMMIT;
END //

DELIMITER ;

CALL spUusTellimus();

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;


DROP PROCEDURE IF EXISTS spUusTellimus;

DELIMITER //

CREATE PROCEDURE spUusTellimus()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction failed. Changes rolled back.' AS ErrorMessage;
    END;

    START TRANSACTION;

    UPDATE tblLadu
    SET Kogus = Kogus - 100
    WHERE ToodeId = 1;

    UPDATE tblTellimus
    SET Kogus = Kogus + 100
    WHERE TellimusId = 1;

    COMMIT;
END //

DELIMITER ;

CALL spUusTellimus();

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;


DROP PROCEDURE IF EXISTS spUusTellimus;

DELIMITER //

CREATE PROCEDURE spUusTellimus()
BEGIN
    DECLARE v_error TEXT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1
            v_error = MESSAGE_TEXT;

        ROLLBACK;

        SELECT CONCAT('An error occurred: ', v_error)
        AS ErrorMessage;
    END;

    START TRANSACTION;

    UPDATE tblLadu
    SET Kogus = Kogus - 100
    WHERE ToodeId = 1;

    UPDATE tblTellimus
    SET Kogus = Kogus + 100
    WHERE TellimusId = 1;

    COMMIT;
END //

DELIMITER ;

CALL spUusTellimus();

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;
