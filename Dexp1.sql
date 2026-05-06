/* 1️⃣ CREATE TABLES */
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(20),
    Marks INT
);

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(20)
);

/* 2️⃣ INSERT RECORDS */
INSERT INTO Students (StudentID, Name, Age, Department, Marks) VALUES
(1, 'Riya', 19, 'CS', 87),
(2, 'Arjun', 20, 'IT', 75),
(3, 'Meena', 21, 'CS', 92),
(4, 'Kiran', 22, 'Mech', 60),
(5, 'Rohit', 20, 'IT', 82);

INSERT INTO Departments (DeptID, DeptName) VALUES
(1, 'CS'),
(2, 'IT'),
(3, 'Mech'),
(4, 'Civil');

/* -----------------------------------------------------------
   3️⃣ SELECT QUERIES (Using Operators)
------------------------------------------------------------*/

/* Select all students */
SELECT * FROM Students;

/* Using WHERE with AND, OR, =, >, < */
SELECT Name, Marks
FROM Students
WHERE Department = 'CS' AND Marks > 80;

/* Using BETWEEN */
SELECT Name, Marks
FROM Students
WHERE Marks BETWEEN 70 AND 90;

/* Using IN operator */
SELECT Name, Department
FROM Students
WHERE Department IN ('CS', 'IT');

/* Using LIKE operator */
SELECT Name
FROM Students
WHERE Name LIKE 'R%';

/* -----------------------------------------------------------
   4️⃣ UPDATE QUERIES
------------------------------------------------------------*/

/* Update single column */
UPDATE Students
SET Marks = 95
WHERE Name = 'Riya';

/* Update multiple columns */
UPDATE Students
SET Marks = 88, Department = 'CS'
WHERE StudentID = 2;

/* -----------------------------------------------------------
   5️⃣ DELETE QUERIES
------------------------------------------------------------*/

/* Delete specific record */
DELETE FROM Students
WHERE Marks < 60;

/* -----------------------------------------------------------
   6️⃣ AGGREGATE & STRING FUNCTIONS
------------------------------------------------------------*/

/* Count total students */
SELECT COUNT(*) AS Total_Students FROM Students;

/* Maximum and average marks */
SELECT MAX(Marks) AS Highest_Mark, AVG(Marks) AS Average_Marks
FROM Students;

/* String functions */
SELECT UPPER(Name) AS UpperCase_Name, SUBSTR(Name, 1, 3) AS ShortName
FROM Students;

/* -----------------------------------------------------------
   7️⃣ GROUP BY, HAVING, ORDER BY
------------------------------------------------------------*/

/* Average marks by department */
SELECT Department, AVG(Marks) AS AvgMarks
FROM Students
GROUP BY Department;

/* Use HAVING to filter grouped data */
SELECT Department, AVG(Marks) AS AvgMarks
FROM Students
GROUP BY Department
HAVING AVG(Marks) > 80;

/* Sort data in descending order */
SELECT * FROM Students
ORDER BY Marks DESC;

/* -----------------------------------------------------------
   8️⃣ SET OPERATORS (UNION, INTERSECT, EXCEPT/MINUS)
------------------------------------------------------------*/

/* UNION - combine data without duplicates */
SELECT Department AS DeptName FROM Students
UNION
SELECT DeptName FROM Departments;

/* UNION ALL - include duplicates */
SELECT Department AS DeptName FROM Students
UNION ALL
SELECT DeptName FROM Departments;

/* INTERSECT - common data (works in Oracle, PostgreSQL) */
SELECT Department AS DeptName FROM Students
INTERSECT
SELECT DeptName FROM Departments;

/* EXCEPT / MINUS - data in first not in second (MySQL 8+ uses EXCEPT, Oracle uses MINUS) */
SELECT Department AS DeptName FROM Students
EXCEPT
SELECT DeptName FROM Departments;

