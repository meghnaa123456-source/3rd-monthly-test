USE [EMPLOYEE database];

CREATE TABLE Department (
	DepartmentID INT PRIMARY KEY,
	DepartmentName VARCHAR(30)
	);
CREATE TABLE Employee(
	EmployeeID INT PRIMARY KEY,
	EmployeeName VARCHAR(50), DepartmentID INT, 
	Salary DECIMAL(10,2), 
	City VARCHAR(30),
	JoinDate DATE
	FOREIGN KEY (DepartmentID)
	REFERENCES
Department(DepartmentID)
);

INSERT INTO Department VALUES
(1,'IT'),
(2,'HR'),
(3,'Sales');

INSERT INTO Employee VALUES
(1,'Asha',1,35000,'Kochi','2024-01-15'),
(2,'Binu',2,28000,'Calicut','2023-06-10'),
(3,'Charan',1,42000,'Kochi','2022-11-01'),
(4,'Diya',3,30000,'Thrissur','2024-03-20'),
(5,'Eshan',3,38000,'Calicut','2021-08-05'),
(6,'Farah',2,32000,'Kochi','2025-02-12');

1)SELECT * FROM [dbo].[Employee];

2)SELECT * FROM [dbo].[Employee] WHERE Salary > 30000;

3)SELECT * FROM [dbo].[Employee]  WHERE City = 'Kochi' ORDER BY Salary DESC;

4)SELECT DepartmentID,COUNT(*) AS TotalEmployees FROM [dbo].[Employee] GROUP BY DepartmentID;

5)SELECT DepartmentID,AVG (Salary) AS AverageSalary FROM [dbo].[Employee] GROUP BY DepartmentID;

6)SELECT E.EmployeeName,D.DepartmentName,E.Salary FROM Employee E INNER JOIN Department D ON E.DepartmentID = D.DepartmentID;

7)SELECT MAX(Salary) AS HighestSalary,
		MIN (Salary) AS LowestSalary
FROM employee;



CREATE TABLE Customer(
		CustomerID INT PRIMARY KEY,
		CustomerName VARCHAR(50),
		City VARCHAR(30)
);

CREATE TABLE Orders(
		OrderID INT PRIMARY KEY,
		CustomerID INT, 
		OrderDate DATE, 
		Amount DECIMAL(10,2), 
		Status VARCHAR(20)
);

INSERT INTO Customer VALUES
(1,'Nila','Kochi'),
(2,'Arun','Calicut'),
(3,'Sara','Kochi'),
(4,'Vivek','Kannur');

INSERT INTO Orders VALUES 
 (201,1,'2025-01-10',4500,'Delivered'),
 (202,2,'2025-01-12',2500,'Pending'),
 (203,1,'2025-02-05',3200,'Delivered'),
(204,3,'2025-02-11',7000,'Cancelled'),
(205,4,'2025-03-01',1800,'Delivered'),
(206,2,'2025-03-08',5200,'Delivered');

1)SELECT * FROM [dbo].[Orders] WHERE Status = 'Delivered';

2)SELECT * FROM [dbo].[Orders] WHERE Amount BETWEEN 2000 AND 5000;

3)SELECT 
	C.CustomerName,
	O.OrderID,
	O.OrderDate,
	O.Amount,
	O.Status
FROM Customer C INNER JOIN Orders O  ON C.CustomerID = O.CustomerID;

4)SELECT 
	C.CustomerName,
	SUM(O.Amount) AS TotalAmount
	FROM Customer c
	INNER JOIN Orders O ON C.CustomerID = O.CustomerID GROUP BY C.CustomerName;


	5)SELECT Status, COUNT (*) AS TotalOrders FROM Orders GROUP BY Status;
		

6)SELECT C.CustomerName FROM Customer C LEFT JOIN Orders O ON C.CustomerID =O.CustomerID WHERE O.OrderID IS NULL;

7)SELECT TOP 1 
		C.CustomerName,
		SUM(O.Amount) AS TotalAmount FROM Customer C INNER JOIN Orders O ON C.CustomerID= O.CustomerID GROUP BY C.CustomerName ORDER BY SUM (O.Amount) DESC;

