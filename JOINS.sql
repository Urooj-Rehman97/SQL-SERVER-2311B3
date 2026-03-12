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

-- JOIN
-- INNER JOIN
SELECT * FROM Faculties INNER JOIN Courses ON Faculties.Course_id = Courses.C_Id;

SELECT F.Id, F.Faculty_Name, C.* FROM Faculties AS F INNER JOIN Courses AS C ON F.Course_id = C.C_Id;