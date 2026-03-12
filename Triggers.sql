USE db_2311b3;
CREATE TABLE tbl_empolyees(ID INT PRIMARY KEY IDENTITY(1,1), E_Name VARCHAR(100) NOT NULL, Designation VARCHAR(100), Salary INT);
INSERT INTO tbl_empolyees VALUES('Hassan', 'Admin Officer', 50000),
								('Aley Raza', 'Accountant', 40000),
								('Ali ', 'Manager', 70000),
								('Usama', 'Manager', 90000),
								('Bilal', 'HR', 50000);

SELECT * FROM tbl_empolyees;
INSERT INTO tbl_empolyees VALUES('Ahmed', 'HR Assistant', 40000);

SELECT * FROM Students;

--Trigger
--After Trigger

CREATE TRIGGER tr_insertEmp
ON Students
AFTER INSERT
as
begin
 print 'New record insert successfully'
end

INSERT INTO Students VALUES('Usama', 'usama@gmail.com', '2307B2');

--Alter Trigger

ALTER TRIGGER tr_insertEmp
ON Students
AFTER INSERT
as
begin
 SELECT * FROM inserted;
end

INSERT INTO Students VALUES('Ali', 'ali@gmail.com', '2307B2');

--Delete Trigger
CREATE TRIGGER tr_deletestd
ON Students
AFTER DELETE
as
begin
 print 'Record Deleted Successfully'
end

SELECT * FROM Students;

DELETE FROM Students WHERE Std_id = 11;

--Alter Delete Trigger
ALTER TRIGGER tr_deletestd
ON Students
AFTER DELETE
as
begin
SELECT * FROM deleted;
end

DELETE FROM Students WHERE Std_id = 5;

--INSTEAD OF TRIGGER
--INSTEAD OF INSERT
CREATE TRIGGER Insted_of_insert
ON Employees
INSTEAD OF INSERT
as
begin
 print 'You are not allow to insert record in this table'
end

SELECT * FROM Employees;
INSERT INTO Employees VALUES('Abc', 'abc@gmail.com');

--INSTEAD OF DELETE
CREATE TRIGGER Insted_of_dlt
ON Employees
INSTEAD OF DELETE
as
begin
 print 'You are not allow to delete record from this table'
end

DELETE FROM Employees WHERE Emp_Id = 4;




