CREATE TABLE Teachers_IndexDemo (
    TeacherID INT PRIMARY KEY,              
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    HireDate DATE
);

SELECT * FROM Teachers_IndexDemo WHERE TeacherID = 3;

CREATE NONCLUSTERED INDEX idx_Department
ON Teachers_IndexDemo (Department);

CREATE NONCLUSTERED INDEX idx_Salary
ON Teachers_IndexDemo (Salary);

SELECT * FROM Teachers_IndexDemo WHERE Department = 'Science';

SELECT * FROM Teachers_IndexDemo WHERE Salary = 80000;

CREATE NONCLUSTERED INDEX idx_Salary ON Teachers_IndexDemo (Salary);

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

SELECT * FROM Teachers_IndexDemo WHERE Salary = 80000;

SELECT * FROM Teachers_IndexDemo WHERE Salary = 80000;


