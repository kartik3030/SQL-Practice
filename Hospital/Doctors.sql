CREATE DATABASE Hospital;
USE Hospital;
CREATE TABLE Doctors (
    id INT PRIMARY KEY,
    FName VARCHAR(20),
    LName VARCHAR(20),
    Specialisation VARCHAR(30),
    Phone VARCHAR(10) NOT NULL,
    Email VARCHAR(30) NOT NULL,
    Dept_ID INT,
    Experience INT NOT NULL
);
INSERT INTO Doctors (
        id,
        FName,
        LName,
        Specialisation,
        Phone,
        Email,
        Dept_ID,
        Experience
    )
VALUES (
        1,
        'John',
        'Doe',
        'Cancer',
        '9624291913',
        'john@gmail.com',
        12,
        2
    ),
    (
        2,
        'Sarah',
        'Smith',
        'Cardiology',
        '9876543210',
        'sarah@gmail.com',
        5,
        6
    ),
    (
        3,
        'Michael',
        'Brown',
        'Neurology',
        '9123456789',
        'michael@gmail.com',
        8,
        4
    ),
    (
        4,
        'Emma',
        'Wilson',
        'Orthopedics',
        '9988776655',
        'emma@gmail.com',
        3,
        7
    ),
    (
        5,
        'David',
        'Taylor',
        'Dermatology',
        '9012345678',
        'david@gmail.com',
        6,
        3
    );
-- Clauses in SQL
--SELECT
SELECT *
FROM doctors;
-- FROM
SELECT FName
FROM doctors;
-- WHERE
SELECT FNAME
FROM doctors
WHERE Experience > 3;
-- GROUP BY
SELECT Specialisation,
    COUNT(*) AS TotalDoctors
FROM Doctors
GROUP BY Specialisation;
;
-- HAVING
SELECT Dept_ID,
    COUNT(*) AS TotalDoctors
FROM Doctors
GROUP BY Dept_ID
HAVING COUNT(*) >= 1;
-- ORDER BY
SELECT FName,
    Experience
FROM Doctors
ORDER BY Experience ASC;
-- LIMIT
SELECT FNAME
FROM doctors
WHERE Experience > 3
LIMIT 2;
-- OFFSET
SELECT FName,
    Experience
FROM Doctors
ORDER BY Experience DESC
LIMIT 2 OFFSET 2;
-- Filtering and Logical operation
SELECT FNAME
FROM doctors
WHERE Specialisation = 'Cancer'
    OR Specialisation = 'Neurology';
SELECT id
FROM doctors
WHERE FName = "John"
    AND Specialisation = "Cancer";
SELECT FNAME
FROM doctors
WHERE Dept_ID BETWEEN 1 and 10;
SELECT FName,
    LName
FROM doctors
WHERE Specialisation IN ("Cancer", "Neurology");
SELECT FName
FROM doctors
WHERE id IS NOT NULL;
-- Aggregate Functions
SELECT Count(id)
from doctors;
Select SUM(Dept_ID)
from doctors;
--Data Manipulation Language
-- insert
INSERT into doctors(
        id,
        FName,
        LName,
        Specialisation,
        Phone,
        Email,
        Dept_ID,
        Experience
    )
VALUES (
        7,
        "Chetan",
        "Gupta",
        "Eyes",
        "1223234462",
        "chetan@gmail.com",
        12,
        7
    );
-- ,update
UPDATE doctors
SET LName = "Aggarwal"
WHERE id = 7
    AND FName = "Chetan";
-- ,delete
DELETE FROM doctors
WHERE id = 7;
SELECT *
FROM doctors;