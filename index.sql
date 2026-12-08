git checkout -b adventure
# kopeeri harjutuste kood faili index.sql
git add index.sql
git commit -m "Indeksite harjutused"
git push -u origin adventure

CREATE DATABASE AdventureSamrjakov;

USE AdventureSamrjakov;

-- Kui tabel on olemas, kustutame selle, et alustada puhtalt lehelt
IF OBJECT_ID('tblEmployee') IS NOT NULL
    DROP TABLE tblEmployee;
GO

CREATE TABLE tblEmployee
(
    Id        int PRIMARY KEY,
    FirstName nvarchar(50),
    LastName  nvarchar(50),
    Salary    int,
    Gender    nvarchar(10),
    City      nvarchar(50)
);
GO

-- Id väärtused on meelega segamini (vaja klastreeritud indeksi teemas)
INSERT INTO tblEmployee VALUES (3, 'John',  'Menco',  4500, 'Male',   'New York');
INSERT INTO tblEmployee VALUES (1, 'Sam',   'Grant',  2500, 'Male',   'London');
INSERT INTO tblEmployee VALUES (4, 'Sara',  'Lacy',   5500, 'Female', 'Tokyo');
INSERT INTO tblEmployee VALUES (5, 'Todd',  'Wilson', 3100, 'Male',   'Toronto');
INSERT INTO tblEmployee VALUES (2, 'Pam',   'Hart',   6500, 'Female', 'Sydney');
INSERT INTO tblEmployee VALUES (6, 'Mary',  'Lambeth', 8000, 'Female', 'Tallinn');
INSERT INTO tblEmployee VALUES (7, 'Ben',   'Hoskins', 7000, 'Male',  'Tartu');
GO

SELECT * FROM tblEmployee;

-- Käivita skript ja veendu, et tabelis on 7 rida.
SELECT COUNT (*) FROM tblEmployee;

-- Leia kõik töötajad, kelle palk on 5000 ja 7000 vahel. 
-- Lülita enne sisse täitmisplaan (Ctrl + M) ja vaata, kas tehti Scan.
SELECT * FROM tblEmployee
WHERE Salary > 5000 AND Salary < 7000;

CREATE INDEX IX_tblEmployee_Salary
ON tblEmployee (Salary ASC);
-- Käivita seejärel uuesti harjutuse 2 päring ja võrdle täitmisplaani.

EXECUTE sp_helpindex tblEmployee;

-- Indeksi kustutamisel tuleb näidata ka tabeli nimi.
DROP INDEX tblEmployee.IX_tblEmployee_City_GUI;
-- teine kirjaviis:
-- DROP INDEX IX_tblEmployee_City_GUI ON tblEmployee;

SET NOCOUNT ON;
DECLARE @i int = 100;
WHILE @i < 20100
BEGIN
    INSERT INTO tblEmployee
    VALUES (@i, 'Nimi' + CAST(@i AS nvarchar(10)), 'Perenimi',
            1000 + (@i * 37) % 9000, 'Male', 'Linn');
    SET @i = @i + 1;
END;

SELECT * FROM tblEmployee
WHERE Salary > 5000 AND Salary < 5010;

EXECUTE sp_helpindex tblEmployee;
SELECT * FROM tblEmployee;

CREATE CLUSTERED INDEX IX_tblEmployee_FirstName
ON tblEmployee (FirstName);

DROP INDEX tblEmployee PK__tblEmplo__3214EC07B8A11AA5;

CREATE CLUSTERED INDEX IX_tblEmployee_Gender_Salary
ON tblEmployee (Gender DESC, Salary ASC);

SELECT * FROM tblEmployee;

CREATE NONCLUSTERED INDEX IX_tblEmployee_FirstName
ON tblEmployee (FirstName);

EXECUTE sp_helpindex tblEmployee;

INSERT INTO tblEmployee VALUES (1, 'Mike', 'Sandoz', 4500, 'Male', 'New York');

INSERT INTO tblEmployee VALUES (1, 'Mike', 'Sandoz', 4500, 'Male', 'New York');
INSERT INTO tblEmployee VALUES (1, 'John', 'Menco',  2500, 'Male', 'London');

SELECT * FROM tblEmployee WHERE Id = 1;
