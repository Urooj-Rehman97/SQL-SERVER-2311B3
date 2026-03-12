use db_2311b3;

CREATE TABLE Employees(Emp_Id INT PRIMARY KEY IDENTITY(1,1), Emp_Name VARCHAR(100) NOT NULL, Emp_Email VARCHAR(100) UNIQUE);
INSERT INTO Employees VALUES('Usama', 'usama@gmail.com'),
							('Hamza', 'hamza@gmail.com'),
							('Ali', 'ali@gmail.com'),
							('Aley Raza', 'aley@gmail.com');
							
SELECT * FROM Employees;

--ALTER Commands
--Add new Column

ALTER TABLE Employees ADD Designation VARCHAR(255);

--Change Column Name

--ALTER TABLE Employees CHANGE Emp_Email Email VARCHAR(100);

--Modify column
ALTER TABLE Employees ALTER COLUMN Emp_Email VARCHAR(255);

-- DELETE Column
ALTER TABLE Employees DROP COLUMN Designation;


