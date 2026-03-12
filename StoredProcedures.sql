USE db_2311B3;
CREATE TABLE Products(Prod_Id INT PRIMARY KEY IDENTITY(1,1), Prod_Name VARCHAR(150) NOT NULL UNIQUE, Prod_Price INT NOT NULL, Prod_Desc TEXT);
INSERT INTO Products VALUES('Product 1', 10000, 'ithiorjyglfkyuvohir'),
                            ('Product 2', 20000, 'ithiorjyglfkyuvohir'),
							('Product 3', 15000, 'ithiorjyglfkyuvohir'),
							('Product 4', 2000, 'ithiorjyglfkyuvohir'),
							('Product 5', 5000, 'ithiorjyglfkyuvohir');

SELECT * FROM Products;

--Custom Stored Procedures

--Create Stored Procedures
CREATE PROCEDURE sp_products
as
BEGIN
SELECT * FROM Products WHERE Prod_Price > 8000;
END

--Execute Stored Procedure
sp_products;
EXECUTE sp_products;

--ALTER Stored Procedure
ALTER PROCEDURE sp_products
as
begin
INSERT INTO Products VALUES('Product 6', 12000, 'ithiorjyglfkyuvohir'),
                            ('Product 7', 8000, 'ithiorjyglfkyuvohir'),
							('Product 8', 3000, 'ithiorjyglfkyuvohir'),
							('Product 9', 2000, 'ithiorjyglfkyuvohir'),
							('Product 10', 5000, 'ithiorjyglfkyuvohir');
SELECT * FROM Products WHERE Prod_Price > 8000;
end

sp_products;

--BuiltIn Stored Procedures
sp_helptext sp_products;

sp_renamedb 'first', 'first_db';

sp_rename 'Products' , 'Tbl_Products';
