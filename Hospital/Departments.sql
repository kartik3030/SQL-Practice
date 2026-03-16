-- Select the database
USE hospital;
-- ==========================================
-- Create Department Table
-- Stores information about hospital departments
-- ==========================================
CREATE TABLE department (
    id INT PRIMARY KEY,
    -- Unique department ID
    dept_name VARCHAR(30) NOT NULL,
    -- Name of the department
    location VARCHAR(50),
    -- Physical location of department in hospital
    head_doctor_id INT,
    -- Doctor who heads the department
    contact_number VARCHAR(10),
    -- Department contact number
    capacity INT,
    -- Maximum capacity of the department
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Record creation time
);
-- ==========================================
-- Insert Dummy Data into Department Table
-- ==========================================
INSERT INTO department (
        id,
        dept_name,
        location,
        head_doctor_id,
        contact_number,
        capacity
    )
VALUES (
        3,
        'Orthopedics',
        'Block A - Floor 1',
        4,
        '9000000003',
        12
    ),
    (
        5,
        'Cardiology',
        'Block B - Floor 2',
        2,
        '9000000005',
        20
    ),
    (
        6,
        'Dermatology',
        'Block C - Floor 1',
        5,
        '9000000006',
        10
    ),
    (
        8,
        'Neurology',
        'Block D - Floor 3',
        3,
        '9000000008',
        15
    ),
    (
        12,
        'Oncology',
        'Block E - Floor 2',
        1,
        '9000000012',
        18
    );
-- ==========================================
-- Remove the contact_number column
-- ==========================================
ALTER TABLE department DROP COLUMN contact_number;
-- ==========================================
-- Create Doctors Table
-- Stores doctor information
-- ==========================================
CREATE TABLE Doctors (
    id INT PRIMARY KEY,
    -- Unique doctor ID
    FName VARCHAR(20),
    -- First name
    LName VARCHAR(20),
    -- Last name
    Specialisation VARCHAR(30),
    -- Doctor specialization
    Phone VARCHAR(10) NOT NULL,
    -- Contact phone
    Email VARCHAR(30) NOT NULL,
    -- Email address
    Dept_ID INT,
    -- Department the doctor belongs to
    Experience INT NOT NULL -- Years of experience
);
-- ==========================================
-- Insert Dummy Data into Doctors Table
-- ==========================================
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
-- ==========================================
-- INNER JOIN
-- Returns rows where Dept_ID matches department.id
-- ==========================================
SELECT Doctors.FName,
    Doctors.LName,
    Doctors.Specialisation,
    department.dept_name,
    department.location
FROM Doctors
    INNER JOIN department ON doctors.Dept_ID = department.id;
--Left Join
SELECT *
FROM department as dept
    LEFT JOIN doctors as doc ON dept.id = doc.Dept_ID;
--Right Join
SELECT *
FROM department as dept
    RIGHT JOIN doctors as doc ON dept.id = doc.Dept_ID;
-- FULL JOIN
Select *
FROM department as dept
    LEFT JOIN doctors as doc ON dept.id = doc.Dept_ID
UNION
SELECT *
FROM department as dept
    RIGHT JOIN doctors as doc ON dept.id = doc.Dept_ID;
-- Union
-- Union helps in combining the comman data from both tables
-- Union ALL : it doesnt remove duplicate
SELECT id
FROM doctors
UNION
SELECT id
FROM department;