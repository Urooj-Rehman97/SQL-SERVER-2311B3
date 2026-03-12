USE db_2311b3;

CREATE TABLE NewBatch(Id INT PRIMARY KEY IDENTITY(101,1), StdName VARCHAR(100) NOT NULL, Email VARCHAR(100) UNIQUE, Age INT CHECK(Age>18), Address VARCHAR(255) DEFAULT  'Karachi' );
INSERT INTO NewBatch VALUES('Faizan', 'faizan@gmail.com', 22, 'Karachi' ),
                        ('Junaid', 'junaid@gmail.com', 22, 'Islamabad' ),
						('Ukasha', 'ukasha@gmail.com', 20, 'Peshawar' ),
						('Ebad', 'ebad@gmail.com', 21, 'Karachi' ),
						('Asim', 'asim@gmail.com', 20, 'Lahore' ),
						('Umer', 'umer@gmail.com', 19, 'Karachi' );

INSERT INTO NewBatch VALUES('Moazzam', 'moazzam@gmail.com', 21, 'Karachi' );

SELECT * FROM NewBatch;

--UPDATE Command
UPDATE NewBatch SET Email = 'umer123@gmail.com', Age = 20 WHERE Id = 106;

--DELETE Command
DELETE FROM NewBatch WHERE Id = 104; 
DELETE FROM NewBatch WHERE StdName = 'Faizan'; 