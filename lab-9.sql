USE Bsc_Honers_520;
--Math functions


------------------------------------------------Part – A:------------------------------------------------------- 
--1. Display the result of 5 multiply by 30. 
SELECT RESULT = 5*30

--2. Find out the absolute value of -25, 25, -50 and 50. 
SELECT ABS(-25) AS RESULT , ABS(25) AS RESULT, ABS(-50) AS RESULT , ABS(50) AS RESULT

--3. Find smallest integer value that is greater than or equal to 25.2, 25.7 and -25.2. 
SELECT CEILING(25.2) AS HIGHESHT1 ,  CEILING(25.7) AS HIGHEST2 , CEILING(-25.7) AS HIGHEST3

--4. Find largest integer value that is smaller than or equal to 25.2, 25.7 and -25.2. 
SELECT FLOOR(25.2) AS LOWER1 ,  FLOOR(25.7) AS LOWER2 , FLOOR(-25.7) AS LOWER3

--5. Find out remainder of 5 divided 2 and 5 divided by 3. 
SELECT RESULT = 5%2 , RESULT2 = 5%3

--6. Find out value of 3 raised to 2nd power and 4 raised 3rd power. 
SELECT POWER(3,2) , POWER(4,3)

--7. Find out the square root of 25, 30 and 50. 
SELECT SQRT(25.00) , SQRT(30.00) , SQRT(50.00)

--8. Find out the square of 5, 15, and 25. 
SELECT SQUARE(5) , SQUARE(15) , SQUARE(25)

--9. Find out the value of PI. 
SELECT PI()

--10. Find out round value of 157.732 for 2, 0 and -2 decimal points. 
SELECT ROUND(157.732,2) , ROUND(157.732,0) , ROUND(157.732,-2) 

--11. Find out exponential value of 2 and 3. 
SELECT EXP(2) , EXP(3)

--12. Find out logarithm having base e of 10 and 2. 
SELECT LOG(10) , LOG(2)

--13. Find out logarithm having base b having value 10 of 5 and 100. 
SELECT LOG10(100) , LOG10(5)

--14. Find sine, cosine and tangent of 3.1415. 
SELECT SIN(3.1415) , COS(3.1415)

--15. Find sign of -25, 0 and 25. 
SELECT SIGN(-25) , SIGN(0) ,SIGN(25)

--16. Generate random number using function. 
SELECT RAND()

------------------------------------------------------------part:-B-------------------------------------------------------
CREATE TABLE EMP_MSTR (
    EmpNo INT PRIMARY KEY,
    EmpName VARCHAR(50),
    JoiningDate DATE,
    Salary DECIMAL(10,2),
    Commission DECIMAL(10,2),
    City VARCHAR(50),
    DeptCode VARCHAR(10)
);

INSERT INTO EMP_MSTR (EmpNo, EmpName, JoiningDate, Salary, Commission, City, DeptCode) VALUES
(101, 'Keyur',   '2002-01-05', 12000.00, 4500.00, 'Rajkot', '3@g'),
(102, 'Hardik',  '2004-02-15', 14000.00, 2500.00, 'Ahmedabad', '3@'),
(103, 'Kajal',   '2006-03-13', 15000.00, 3000.00, 'Baroda',    '3-GD'),
(104, 'Bhoomi',  '2005-06-15', 12500.00, 1000.00, 'Ahmedabad', '1A3D'),
(105, 'Harmit',  '2004-02-25', 14000.00, 2000.00, 'Rajkot',    '312A');

--1. Display the result of Salary plus Commission.
SELECT result = salary + commission
from EMP_MSTR;

--2. Find smallest integer value that is greater than or equal to 55.2, 35.7 and -55.2. 
SELECT CEILING(55.2) , CEILING(35.7) , CEILING(-55.2)

--3. Find largest integer value that is smaller than or equal to 55.2, 35.7 and -55.2. 
SELECT FLOOR(55.2) , FLOOR(35.7) , FLOOR(-55.2)

--4. Find out remainder of 55 divided 2 and 55 divided by 3. 
SELECT 55%2 , 55%3;

--5. Find out value of 23 raised to 2nd power and 14 raised 3rd power. 
SELECT POWER(23,2) , POWER(14,3)

-------------------------------------------------------Part – C:----------------------------------------------- 
--1. Retrieve the details of employees whose total earnings (Salary + Commission) are greater than 15000.
SELECT RESULT = Salary + Commission
FROM EMP_MSTR
WHERE Salary + Commission >15000;

--2. Find the details of employees whose commission is more than 25% of their salary.
SELECT EmpName 
FROM EMP_MSTR
WHERE Commission > (SALARY*25)/100

--3. List the employees who joined before 2005 and whose total earnings (Salary + Commission) are greater 
--than 15000.
SELECT EmpName,RESULT = Salary + Commission
FROM EMP_MSTR
WHERE Salary + Commission >15000 AND JoiningDate <'2005-01-01';

--4. Find employees whose total earnings (Salary + Commission) are at least double their salary. 
SELECT EmpName 
FROM EMP_MSTR
WHERE Commission + SALARY > Salary*2

-------------------------------------String functions -----------------------------------------------
----------------------------------------Part – A:-------------------------------------------------- 
--1. Find the length of following. (I) NULL    (II) ‘   hello     ’   (III)  Blank 
SELECT LEN(NULL) , len('hello') , len('blank')

--2. Display your name in lower & upper case.
select lower('jenil') , UPPER('jenilptl')

--3. Display first three characters of your name. 
select left('jenilptl' , 3)

--4. Display 3rd to 10th character of your name. 
select SUBSTRING('jenilpatel' , 3,7)

--5. Write a query to convert ‘abc123efg’ to ‘abcXYZefg’ & ‘abcabcabc’ to ‘ab5ab5ab5’ using REPLACE. 
select REPLACE('abc123efg' , '123' , 'XYZ') 

--6. Write a query to display ASCII code for ‘a’,’A’,’z’,’Z’, 0, 9. 
SELECT ASCII('A')

--7. Write a query to display character based on number 97, 65,122,90,48,57. 
SELECT CHAR(97) , CHAR(65) , CHAR(122) , CHAR(90) , CHAR(48) , CHAR(57)

--8. Write a query to remove spaces from left of a given string ‘ hello world  ‘. 
SELECT LTRIM('  HELLO WORLD  ');
--9. Write a query to remove spaces from right of a given string ‘ hello world  ‘. 
SELECT RTRIM('  HELLO WORLD  ');
--10. Write a query to display first 4 & Last 5 characters of ‘SQL Server’. 
SELECT LEFT('SQL SERVER' , 4) , RIGHT('SQL SERVER' , 5)

--11. Write a query to convert a string ‘1234.56’ to number (Use cast and convert function). 
SELECT CAST('1234.56' AS decimal(6,2))
--12. Write a query to convert a float 10.58 to integer (Use cast and convert function). 
SELECT CAST(10.58 AS INT)
--13. Put 10 space before your name using function. 
SELECT SPACE(10) +'DARSHAN'
--14. Combine two strings using + sign as well as CONCAT (). 
SELECT 'JENIL' +'PATEL'
SELECT CONCAT('JENIL', 'PATEL')
--15. Find reverse of “Darshan”.
SELECT REVERSE('DARSHAN')
--16. Repeat your name 3 times. 
SELECT REPLICATE('DARSHAN' ,3)