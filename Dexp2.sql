CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);

CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    Salary INT,
    ManagerID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

/* 2️⃣ INSERT RECORDS INTO Department */
INSERT INTO Department (DeptID, DeptName, Location) VALUES
(1, 'HR', 'Mumbai'),
(2, 'IT', 'Pune'),
(3, 'Sales', 'Delhi'),
(4, 'Accounts', 'Chennai');

/* 3️⃣ INSERT RECORDS INTO Employee */
INSERT INTO Employee (EmpID, EmpName, DeptID, Salary, ManagerID) VALUES
(101, 'Riya', 1, 45000, NULL),
(102, 'Arjun', 2, 60000, 105),
(103, 'Meena', 2, 55000, 105),
(104, 'Kiran', 3, 40000, 101),
(105, 'Rohit', 2, 80000, NULL),
(106, 'Priya', 4, 50000, 101);

/* ============================================================
   🔸 2️⃣ TYPES OF JOINS
   ============================================================ */

/* ➤ INNER JOIN: Returns only matching records */
SELECT EmpName, DeptName, Salary
FROM Employee
INNER JOIN Department ON Employee.DeptID = Department.DeptID;

/* ➤ LEFT JOIN: Returns all employees even if they have no matching department */
SELECT EmpName, DeptName
FROM Employee
LEFT JOIN Department ON Employee.DeptID = Department.DeptID;

/* ➤ RIGHT JOIN: Returns all departments even if no employees exist */
SELECT EmpName, DeptName
FROM Employee
RIGHT JOIN Department ON Employee.DeptID = Department.DeptID;

/* ➤ FULL OUTER JOIN (works in Oracle, PostgreSQL; for MySQL use UNION) */
SELECT EmpName, DeptName
FROM Employee
LEFT JOIN Department ON Employee.DeptID = Department.DeptID
UNION
SELECT EmpName, DeptName
FROM Employee
RIGHT JOIN Department ON Employee.DeptID = Department.DeptID;

/* ➤ SELF JOIN: Employee with their manager */
SELECT e.EmpName AS Employee, m.EmpName AS Manager
FROM Employee e
LEFT JOIN Employee m ON e.ManagerID = m.EmpID;

/* ============================================================
   🔸 3️⃣ SUBQUERIES
   ============================================================ */

/* ➤ Single Row Subquery: Find employees earning more than Riya */
SELECT EmpName, Salary
FROM Employee
WHERE Salary > (SELECT Salary FROM Employee WHERE EmpName = 'Riya');

/* ➤ Multiple Row Subquery with IN */
SELECT EmpName, Salary
FROM Employee
WHERE DeptID IN (SELECT DeptID FROM Department WHERE Location = 'Pune');

/* ➤ Correlated Subquery: Employees earning more than average of their department */
SELECT EmpName, Salary, DeptID
FROM Employee e
WHERE Salary > (
    SELECT AVG(Salary) FROM Employee WHERE DeptID = e.DeptID
);

/* ➤ Subquery with ANY and ALL */
SELECT EmpName, Salary
FROM Employee
WHERE Salary > ALL (SELECT Salary FROM Employee WHERE DeptID = 1);

/* ============================================================
   🔸 4️⃣ VIEWS
   ============================================================ */

/* ➤ Create a simple view for Employee details */
CREATE VIEW Employee_View AS
SELECT EmpName, DeptName, Salary
FROM Employee
INNER JOIN Department ON Employee.DeptID = Department.DeptID;

/* ➤ Display data from the view */
SELECT * FROM Employee_View;

/* ➤ Create view for high salary employees */
CREATE VIEW HighSalaryEmp AS
SELECT EmpName, Salary FROM Employee WHERE Salary > 50000;

/* ➤ Using view in a query */
SELECT * FROM HighSalaryEmp WHERE Salary BETWEEN 50000 AND 80000;

/* ➤ Drop a view (optional) */
DROP VIEW HighSalaryEmp;