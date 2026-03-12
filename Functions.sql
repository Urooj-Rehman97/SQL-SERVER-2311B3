USE db_2311b3;

--Functions
--Function without Parameter

CREATE FUNCTION showMessage()
RETURNS VARCHAR(255)
as
begin
 return 'Hello I am function without parameter'
end

SELECT dbo.showMessage()

--Function with Parameter

CREATE FUNCTION sq(@num int)
returns int
as
begin
 return @num * @num
end

SELECT dbo.sq(3)

--ALTER FUNCTION
ALTER FUNCTION showMessage()
RETURNS VARCHAR(255)
as
begin
 return 'Hello World'
end

--Functions with Multiple

CREATE Function addition(@num1 int, @num2 int)
returns int
as
begin
return @num1 + @num2
end


SELECT dbo.addition(5,7)
SELECT dbo.addition(12,7)

--Functions with If-else
CREATE FUNCTION checkAge(@age int)
returns VARCHAR(255)
as
begin
if(@age>=18)
begin
 return 'You are Eligible'
end

 return 'You are not Eligible'
end

SELECT dbo.checkAge(28)
SELECT dbo.checkAge(12)