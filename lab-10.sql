use Bsc_Honers_520

create table STUDENT_INFO(
RNo int,
Name varchar(20),
Branch varchar(20),
SPI decimal(4,2),
Bklog int,
)

insert into STUDENT_INFO values
(101, 'Raju', 'CE', 8.80, 0),
(102, 'Amit', 'CE', 2.20, 3),
(103, 'Sanjay', 'ME', 1.50,6),
(104, 'Neha', 'EC', 7.65, 1),
(105, 'Meera', 'EE', 5.52, 2),
(106, 'Mahesh', 'EC', 4.50, 3);


--------------------------------------------Part – A: Views (First create a view then display all views)------------------------------------------
--1. Create a view Personal with all columns.
create view Personal
as
select * from STUDENT_INFO

--2. Create a view Student_Details having columns Name, Branch & SPI.
create view Student_Details
as
select Name,Branch,SPI from STUDENT_INFO

--3. Create a view AcademicData having columns RNo, Name, Branch.
create view AcademicData
as
select RNo,Name,Branch from STUDENT_INFO

--4. Create a view Student_ bklog having all columns but students whose bklog more than 2.
create view Student_bklog
as
select *from STUDENT_INFO where Bklog>2

--5. Create a view Student_Pattern having RNo, Name & Branch columns in which Name consists of four letters.
create view Student_Pattern
as
select Rno,Name,branch from STUDENT_INFO where Name like '____'

--6. Insert a new record to AcademicData view. (107, Meet, ME).
insert into AcademicData values (107, 'Meet', 'ME')

--7. Update the branch of Amit from CE to ME in Student_Details view.
UPDATE STUDENT_INFO 
SET Branch='ME'
WHERE Name='Amit';

SELECT * FROM STUDENT_INFO;

--8. Delete a student whose roll number is 104 from AcademicData view.
DELETE FROM AcademicData
WHERE RNo= 104;

SELECT * FROM AcademicData;

--9. Create view for the student whose name starts with M and ends with a, having SPI more than 6 and backlog less than 2.
CREATE VIEW STD AS
SELECT NAME
FROM STUDENT_INFO
WHERE Name='M%a' AND SPI>6 AND Bklog<2;

SELECT * FROM STD;

--10. Create the view for the students whose name contains vowel.CREATE VIEW STD_INFO AS
SELECT NAME
FROM STUDENT_INFO
WHERE Name LIKE '%[A,E,I,O,U]%' ;--------------------------------------------------------Part – B:------------------------------------------------------------
--1. Create a view that displays information of all students whose SPI is above 8.5
CREATE VIEW S1 AS
SELECT * 
FROM STUDENT_INFO
WHERE SPI>8.5;

--2. Create a view that displays 0 backlog students.
CREATE VIEW S2 AS
SELECT * 
FROM STUDENT_INFO
WHERE SPI>8.5;

--3. Create a view Computerview that displays CE branch data only.
CREATE VIEW Computerview AS
SELECT *
FROM STUDENT_INFO
WHERE Branch='CE';

------------------------------------------------------Part – C:-----------------------------------------------------------
--1. Create a view Result_EC that displays the name and SPI of students with SPI less than 5 of branch EC.
CREATE VIEW Result_EC AS
SELECT Name,SPI,Branch
FROM STUDENT_INFO
WHERE Branch='EC' AND SPI<5;

--2. Update the result of student MAHESH to 4.90 in Result_EC view.

UPDATE Result_EC 
SET SPI=4.90
WHERE Name='MAHESH';

SELECT * FROM Result_EC;

--3. Create a view Stu_Bklog with RNo, Name and Bklog columns in which name starts with ‘M’ and having bklogs more than 5.
CREATE VIEW Stu_Bklog AS
SELECT Name,SPI,Branch
FROM STUDENT_INFO
WHERE Name LIKE 'M%' AND Bklog>5;

--4. Drop Computerview form the database.
DROP VIEW Computerview;