USE db_2311b3;

CREATE TABLE Courses(C_Id INT PRIMARY KEY IDENTITY(1,1), C_Name VARCHAR(100) UNIQUE);
CREATE TABLE Faculties(Id INT PRIMARY KEY IDENTITY(101,1), Faculty_Name VARCHAR(100) NOT NULL, Course_id INT Foreign KEY REFERENCES Courses(C_Id));

INSERT INTO Courses VALUES('BMW'),
						  ('Bootstrap & JQuery'),
						  ('PHP'),
						  ('PJS'),
						  ('MySQL'),
						  ('C#'),
						  ('ASP.NET');

INSERT INTO Faculties VALUES('Urooj Rehman',7),
							('Shumaila', 3),
							('Laiba',2),
							('Fariha',5),
							('Faraz', 4),
							('Haris', 6),
							('Fiza', 1);
SELECT * FROM Courses;
SELECT * FROM Faculties;

-- SELECT INTO Command
--ALL ROWS and Columns Backup using SELECT INTO
SELECT * INTO MyFaculties FROM Faculties;
SELECT * FROM MyFaculties;

DROP TABLE MyFaculties;

--Particular Columns Backup using SELECT INTO

SELECT Id, Faculty_Name INTO MyFaculties FROM Faculties;

--Particular Rows Backup using SELECT INTO
SELECT * INTO MyFaculties FROM Faculties WHERE Id IN (101,103,105);

--Backup Rows and columns From more than one table

SELECT F.Id, F.Faculty_Name, C.* INTO FacultyRecords FROM Faculties AS F INNER JOIN  Courses AS C ON F.Course_id = C.C_Id;

SELECT * FROM FacultyRecords;

DROP TABLE FacultyRecords;

--Backup Table From one Database from another Database

SELECT F.Id, F.Faculty_Name, C.* INTO first.dbo.FacultyRecords FROM Faculties AS F INNER JOIN  Courses AS C ON F.Course_id = C.C_Id;

--Backup Table without data
DROP TABLE FacultyBackup;
SELECT * INTO FacultyBackup FROM Faculties WHERE 1 <> 1;

SELECT * FROM FacultyBackup;

