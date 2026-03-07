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
    );
SELECT *
FROM doctors