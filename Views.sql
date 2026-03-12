USE db_2311b3;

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

--Views

CREATE VIEW Cus_Order

as
SELECT C.*,O.Pro_Name, O.Order_Desc FROM Customer as C INNER JOIN Order_Table as O ON C_id = Customer_Id;

SELECT * FROM Cus_Order;

--Alter Existing View

ALTER VIEW Cus_Order

as
SELECT C.*,O.Pro_Name FROM Customer as C INNER JOIN Order_Table as O ON C_id = Customer_Id;

sp_helptext Cus_Order;

CREATE VIEW VW_Customer
as
SELECT * FROM Customer WHERE Customer_Id IN (1,3,5);

SELECT * FROM VW_Customer;

-- INSERT WITH VIEW

INSERT INTO VW_Customer VALUES('Ebad','ebad@gmail.com');

-- Update With View
UPDATE VW_Customer SET Cus_Email = 'faizan123@gmail.com' WHERE Customer_Id = 1;

--DELETE With View
DELETE FROM VW_Customer Where Customer_Id = 5;

DROP VIEW VW_Customer;