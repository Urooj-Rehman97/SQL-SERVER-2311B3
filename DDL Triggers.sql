--DDL Triggers
CREATE DATABASE ddl_trigger;
USE ddl_trigger;


--CREATE_TABLE
CREATE TRIGGER CreateTable
ON DATABASE
FOR CREATE_TABLE
as
begin
print 'New table created into the database'
end

CREATE TABLE New(ID INT PRIMARY KEY IDENTITY(1,1));

SELECT * FROM New;

--ALTER TABLE
CREATE TRIGGER AlterTable
ON DATABASE
FOR ALTER_TABLE
as
begin
print 'Someone Alter the existing Table'
end

ALTER TABLE New ADD NewUser VARCHAR(100);