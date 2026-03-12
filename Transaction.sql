USE db_2311b3;
CREATE TABLE clients(ID INT PRIMARY KEY IDENTITY(1,1), [Name] VARCHAR(100), Email VARCHAR(100));
INSERT INTO clients VALUES('Abc', 'abc@gmail.com'),
                          ('Xyz','xyz@gmail.com');

UPDATE clients SET Name = 'Abcd' WHERE ID = 1;

SELECT * FROM clients;

begin transaction
UPDATE clients SET Name = 'Abc' WHERE ID = 1;
commit transaction

begin transaction
INSERT INTO clients VALUES('Mno', 'mno@gmail.com');
rollback transaction

