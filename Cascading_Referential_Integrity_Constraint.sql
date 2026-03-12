Use db_2311b3;
CREATE TABLE Customer(Customer_Id INT PRIMARY KEY IDENTITY(0,1), Cus_Name VARCHAR(100) NOT NULL, Cus_Email VARCHAR(100));

INSERT INTO Customer VALUES('Unknown' , 'unknown'),
                           ('Faizan','faizan@gmail.com'),
						   ('Moazzam','moazzam@gmail.com'),
						   ('Umer','umer@gmail.com'),
						   ('Ukasha','ukasha@gmail.com'),
						   ('Hunain','hunain@gmail.com');

SELECT * FROM Customer;

CREATE Table Order_Table(Order_Id INT PRIMARY KEY IDENTITY(201,1), Pro_Name VARCHAR(100) NOT NULL, Order_Desc TEXT , C_Id INT FOREIGN KEY REFERENCES Customer(Customer_Id));
INSERT INTO Order_Table VALUES('Abc','sfjrkfuplgnkltyj', 3),
							  ('Xyz','euirhrioeyk', 2),
							  ('Mno','yuerejoryihjkgr',4),
							  ('Abc','eruikopeyojmh56', 2),
							  ('Pqr','ufi05ylm krtu09r',1);

SELECT * FROM Order_Table;

DELETE FROM Customer WHERE Customer_Id = 1;
--Update Customer SET Customer_Id = 6 WHERE Customer_Id = 2;

DROP TABLE Customer;
DROP TABLE Order_Table;

--Cascading Referential Integrity Constraint

CREATE TABLE Customer(Customer_Id INT PRIMARY KEY IDENTITY(0,1), Cus_Name VARCHAR(100) NOT NULL, Cus_Email VARCHAR(100));

INSERT INTO Customer VALUES('Unknown' , 'unknown'),
                           ('Faizan','faizan@gmail.com'),
						   ('Moazzam','moazzam@gmail.com'),
						   ('Umer','umer@gmail.com'),
						   ('Ukasha','ukasha@gmail.com'),
						   ('Hunain','hunain@gmail.com');

--cascade
CREATE Table Order_Table(Order_Id INT PRIMARY KEY IDENTITY(201,1), Pro_Name VARCHAR(100) NOT NULL, Order_Desc TEXT , C_Id INT FOREIGN KEY REFERENCES Customer(Customer_Id) 
ON DELETE Cascade
ON UPDATE Cascade
);
INSERT INTO Order_Table VALUES('Abc','sfjrkfuplgnkltyj', 3),
							  ('Xyz','euirhrioeyk', 2),
							  ('Mno','yuerejoryihjkgr',4),
							  ('Abc','eruikopeyojmh56', 2),
							  ('Pqr','ufi05ylm krtu09r',1);

SELECT * FROM Customer;
SELECT * FROM Order_Table;

--Set NULL
CREATE Table Order_Table(Order_Id INT PRIMARY KEY IDENTITY(201,1), Pro_Name VARCHAR(100) NOT NULL, Order_Desc TEXT , C_Id INT FOREIGN KEY REFERENCES Customer(Customer_Id) 
ON DELETE set null
ON UPDATE set null
);
INSERT INTO Order_Table VALUES('Abc','sfjrkfuplgnkltyj', 3),
							  ('Xyz','euirhrioeyk', 2),
							  ('Mno','yuerejoryihjkgr',4),
							  ('Abc','eruikopeyojmh56', 2),
							  ('Pqr','ufi05ylm krtu09r',1);

DELETE FROM Customer WHERE Customer_Id = 2;

--set default
CREATE Table Order_Table(Order_Id INT PRIMARY KEY IDENTITY(201,1), Pro_Name VARCHAR(100) NOT NULL, Order_Desc TEXT , C_Id INT  Default 0 FOREIGN KEY REFERENCES Customer(Customer_Id)
ON DELETE set default
ON UPDATE set default
);
INSERT INTO Order_Table VALUES('Abc','sfjrkfuplgnkltyj', 3),
							  ('Xyz','euirhrioeyk', 2),
							  ('Mno','yuerejoryihjkgr',4),
							  ('Abc','eruikopeyojmh56', 2),
							  ('Pqr','ufi05ylm krtu09r',1);


DELETE FROM Customer WHERE Customer_Id = 2;
