CREATE DATABASE db_2311b3;
use db_2311b3;
CREATE TABLE Students(Std_id INT identity(1,1), Std_name VARCHAR(50), Std_Email VARCHAR(100), Batch_code VARCHAR(20));
SELECT * FROM Students;

INSERT INTO Students(Std_name, Std_Email, Batch_code) VALUES('Abc', 'abc@gmail.com', '2311B3');

--Insert Multiple Records

INSERT INTO Students(Std_name, Std_Email, Batch_code)
VALUES ('Xyz', 'xyz@gmail.com', '2311B3'),
       ('Mno', 'mno@gmail.com', '2311B3');

--Select Query with Where Clause

SELECT * FROM Students WHERE Std_id = 3;

INSERT INTO Students VALUES('Ali', 'ali@gmail.com', '2307B2'),
						   ('Shantul', 'shantul@gmail.com', '2311B3'),
						   ('Rubab', 'rubab@gmail.com', '2311B3'),
						   ('Ahmed', 'ahmed@gmail.com', '2307B2'),
						   ('Hanzala', 'hanzala@gmail.com', '2307C1');

SELECT Std_name, Std_Email FROM Students WHERE Batch_code = '2307B2';




