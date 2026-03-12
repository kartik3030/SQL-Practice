-- =========================================
-- DATABASE CREATION
-- =========================================
-- Create a new database named Hospital
CREATE DATABASE Hospital;
-- Select the Hospital database so all further operations run inside it
USE Hospital;
-- =========================================
-- TABLE CREATION
-- =========================================
-- Create a table named Doctors
-- This table stores doctor information
CREATE TABLE Doctors (
    -- Unique identifier for each doctor
    id INT PRIMARY KEY,
    -- Doctor's first name (max 20 characters)
    FName VARCHAR(20),
    -- Doctor's last name (max 20 characters)
    LName VARCHAR(20),
    -- Medical specialization of the doctor
    Specialisation VARCHAR(30),
    -- Phone number (cannot be NULL)
    Phone VARCHAR(10) NOT NULL,
    -- Email address (cannot be NULL)
    Email VARCHAR(30) NOT NULL,
    -- Department ID the doctor belongs to
    Dept_ID INT,
    -- Years of experience (must have a value)
    Experience INT NOT NULL
);
-- =========================================
-- INSERT DATA INTO TABLE
-- =========================================
-- Insert multiple doctor records into Doctors table
INSERT INTO Doctors (
        id,
        FName,
        LName,
        Specialisation,
        Phone,
        Email,
        Dept_ID,
        Experience
    ) -- Values for each doctor row
VALUES -- Doctor 1
    (
        1,
        'John',
        'Doe',
        'Cancer',
        '9624291913',
        'john@gmail.com',
        12,
        2
    ),
    -- Doctor 2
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
    -- Doctor 3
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
    -- Doctor 4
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
    -- Doctor 5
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
-- =========================================
-- BASIC SQL CLAUSES
-- =========================================
-- SELECT
-- Retrieve all columns and all rows from the doctors table
SELECT *
FROM doctors;
-- Retrieve only the first name column from doctors table
SELECT FName
FROM doctors;
-- WHERE
-- Filter rows where Experience is greater than 3
SELECT FNAME
FROM doctors
WHERE Experience > 3;
-- =========================================
-- GROUP BY CLAUSE
-- =========================================
-- Group rows by Specialisation
-- COUNT(*) counts number of doctors in each specialization
SELECT Specialisation,
    COUNT(*) AS TotalDoctors
FROM Doctors
GROUP BY Specialisation;
-- =========================================
-- HAVING CLAUSE
-- =========================================
-- HAVING filters groups after GROUP BY
-- This returns departments having at least 1 doctor
SELECT Dept_ID,
    COUNT(*) AS TotalDoctors
FROM Doctors
GROUP BY Dept_ID
HAVING COUNT(*) >= 1;
-- =========================================
-- ORDER BY CLAUSE
-- =========================================
-- Sort doctors by Experience in ascending order
SELECT FName,
    Experience
FROM Doctors
ORDER BY Experience ASC;
-- =========================================
-- LIMIT CLAUSE
-- =========================================
-- Return only first 2 rows where Experience > 3
SELECT FNAME
FROM doctors
WHERE Experience > 3
LIMIT 2;
-- =========================================
-- OFFSET CLAUSE
-- =========================================
-- Sort by Experience in descending order
-- Skip first 2 rows and then return next 2 rows
SELECT FName,
    Experience
FROM Doctors
ORDER BY Experience DESC
LIMIT 2 OFFSET 2;
-- =========================================
-- FILTERING WITH LOGICAL OPERATORS
-- =========================================
-- OR operator
-- Return doctors who specialize in Cancer OR Neurology
SELECT FNAME
FROM doctors
WHERE Specialisation = 'Cancer'
    OR Specialisation = 'Neurology';
-- AND operator
-- Return id where doctor name is John AND specialization is Cancer
SELECT id
FROM doctors
WHERE FName = "John"
    AND Specialisation = "Cancer";
-- BETWEEN operator
-- Return doctors whose Dept_ID lies between 1 and 10
SELECT FNAME
FROM doctors
WHERE Dept_ID BETWEEN 1 AND 10;
-- IN operator
-- Return doctors whose specialization matches given list
SELECT FName,
    LName
FROM doctors
WHERE Specialisation IN ("Cancer", "Neurology");
-- IS NOT NULL
-- Return rows where id column contains a value
SELECT FName
FROM doctors
WHERE id IS NOT NULL;
-- =========================================
-- AGGREGATE FUNCTIONS
-- =========================================
-- COUNT
-- Count total number of doctor records
SELECT COUNT(id)
FROM doctors;
-- SUM
-- Calculate total of all Dept_ID values
SELECT SUM(Dept_ID)
FROM doctors;
-- =========================================
-- DATA MANIPULATION LANGUAGE (DML)
-- =========================================
-- INSERT
-- Add a new doctor record into table
INSERT INTO doctors (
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
-- UPDATE
-- Modify the last name of the doctor with id = 7
UPDATE doctors
SET LName = "Aggarwal"
WHERE id = 7
    AND FName = "Chetan";
-- DELETE
-- Remove the doctor record with id = 7
DELETE FROM doctors
WHERE id = 7;
-- =========================================
-- FINAL DATA CHECK
-- =========================================
-- Display all remaining records from doctors table
SELECT *
FROM doctors;
-- =========================================
-- DATA DEFINITION LANGUAGE (DDL)
-- =========================================
-- DDL includes commands like:
-- CREATE  -> create database or tables
CREATE DATABASE temp;
USE temp;
CREATE TABLE temp_table;
-- ALTER   -> modify table structure
ALTER TABLE Doctors
ADD Age INT DEFAULT 30;
-- 
ALTER TABLE doctors
MODIFY Age DEFAULT 20;
-- 
ALTER TABLE doctors
    RENAME COLUMN Age TO AGE;
-- 
-- MANY MORE COMMANDS
-- DROP    -> delete tables or databases
DROP TABLE temp_table;
DROP DATABASE temp;