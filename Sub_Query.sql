USE db_2311b3;

CREATE TABLE Dept(Dept_Id INT PRIMARY KEY IDENTITY(121,1), Dept_Name VARCHAR(100) );
INSERT INTO Dept VALUES('Admin'),
						('Academics'),
						('Marketing');

CREATE TABLE Emp(Id INT PRIMARY KEY IDENTITY(1,1), Name VARCHAR(100) NOT NULL, Email VARCHAR(100) NOT NULL, Dept_Id INT FOREIGN KEY REFERENCES Dept (Dept_Id));
INSERT INTO Emp VALUES('Faizan','faizan@gmail.com', 121),
					  ('Moazzam','moazzam@gmail.com', 123),
					  ('Umer','umer@gmail.com', 122),
					  ('Ukasha','ukasha@gmail.com',121),
					  ('Hunain','hunain@gmail.com',123);

SELECT * FROM Emp;
SELECT * FROM Dept;

--SubQuery
--Scalar SubQuery

SELECT Name FROM EMP WHERE Dept_Id = (SELECT Dept_Id FROM Dept WHERE Dept_Name = 'Admin');

--MultiValued SubQuery
--Self-Contained Subquery

SELECT * FROM EMP WHERE Dept_Id in (SELECT Dept_Id FROM Dept WHERE Dept_Name = 'Admin' OR Dept_Name = 'Marketing');

--Co related subquery

CREATE TABLE Customer(Customer_Id INT PRIMARY KEY IDENTITY(0,1), Cus_Name VARCHAR(100) NOT NULL, Cus_Email VARCHAR(100));

INSERT INTO Customer VALUES('Unknown' , 'unknown'),
                           ('Faizan','faizan@gmail.com'),
						   ('Moazzam','moazzam@gmail.com'),
						   ('Umer','umer@gmail.com'),
						   ('Ukasha','ukasha@gmail.com'),
						   ('Hunain','hunain@gmail.com');


CREATE Table Order_Table(Order_Id INT PRIMARY KEY IDENTITY(201,1), Pro_Name VARCHAR(100) NOT NULL, Order_Desc TEXT , C_Id INT FOREIGN KEY REFERENCES Customer(Customer_Id));
INSERT INTO Order_Table VALUES('Abc','sfjrkfuplgnkltyj', 3),
							  ('Xyz','euirhrioeyk', 2),
							  ('Mno','yuerejoryihjkgr',4),
							  ('Abc','eruikopeyojmh56', 2),
							  ('Pqr','ufi05ylm krtu09r',1);
SELECT * FROM Customer;

SELECT * FROM Order_Table;

SELECT O.Pro_Name, O.Order_Desc FROM Order_Table as O WHERE Order_Id in (SELECT O.Order_Id FROM Order_Table as O INNER JOIN Customer as C ON C_id = Customer_Id );