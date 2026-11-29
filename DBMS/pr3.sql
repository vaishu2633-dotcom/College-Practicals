CREATE DATABASE company_db;
USE company_db;

CREATE TABLE Department (DeptID INT PRIMARY KEY,DeptName VARCHAR(50));

CREATE TABLE Employee (EmpID INT PRIMARY KEY,EmpName VARCHAR(50),Salary INT,DeptID INT,ManagerID INT,FOREIGN KEY (DeptID) REFERENCES Department(DeptID));

INSERT INTO Department VALUES(1, 'HR'),(2, 'IT'),(3, 'Finance'),(4, 'Marketing');

INSERT INTO Employee VALUES(101, 'Amit', 30000, 1, NULL),(102, 'Priya', 45000, 2, 101),(103, 'Rahul', 35000, 2, 101),(104, 'Sneha', 50000, 3, 102),(105, 'Riya', 25000, NULL, 102);

SELECT Employee.EmpName, Department.DeptName FROM Employee INNER JOIN Department ON Employee.DeptID = Department.DeptID;

 SELECT Employee.EmpName, Department.DeptName FROM Employee LEFT JOIN Department ON Employee.DeptID = Department.DeptID;
 
SELECT Employee.EmpName, Department.DeptName FROM Employee RIGHT JOIN Department ON Employee.DeptID = Department.DeptID;

SELECT Employee.EmpName, Department.DeptName FROM Employee LEFT JOIN Department ON Employee.DeptID = Department.DeptID
UNION
SELECT Employee.EmpName, Department.DeptName FROM Employee RIGHT JOIN Department ON Employee.DeptID = Department.DeptID;
SELECT E.EmpName AS Employee, M.EmpName AS Manager FROM Employee E LEFT JOIN Employee M ON E.ManagerID = M.EmpID;

SELECT EmpName, Salary FROM Employee WHERE Salary > ( SELECT AVG(Salary) FROM Employee );
SELECT EmpName, Salary FROM Employee WHERE Salary = ( SELECT MAX(Salary) FROM Employee);

CREATE VIEW Employee_View AS
SELECT EmpID, EmpName, Salary FROM Employee;
SELECT * FROM Employee_View;
CREATE VIEW Employee_Department AS
SELECT E.EmpName, D.DeptName, E.Salary FROM Employee E INNER JOIN Department D ON E.DeptID = D.DeptID; 
DROP VIEW Employee_View;
DROP VIEW Employee_Department;