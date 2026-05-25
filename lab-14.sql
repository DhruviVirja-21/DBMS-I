use Bsc_Honers_520

create table STUDENT_DATA(
Rno int ,
Name varchar(20),
City varchar(20),
DID int 
)
CREATE TABLE DEPARTMENT(DID INT,DName VARCHAR(20),)
CREATE TABLE ACADEMIC(
RNO INT, 
SPI DECIMAL(4,2),
BKLOG INT
)

INSERT INTO STUDENT_DATA VALUES
(101, 'Raju' ,'Rajkot', 10),
(102, 'Amit', 'Ahmedabad', 20),
(103, 'Sanjay', 'Baroda', 40),
(104, 'Neha', 'Rajkot', 20),
(105, 'Meera', 'Ahmedabad', 30),
(106, 'Mahesh', 'Baroda', 10);

INSERT INTO DEPARTMENT VALUES
(10, 'Computer'),
(20, 'Electrical'),
(30, 'Mechanical'),
(40, 'Civil')

INSERT INTO ACADEMIC VALUES 
    (101, 8.8, 0),
    (102, 9.2, 2),
    (103, 7.6, 1),
    (104, 8.2, 4),
    (105, 7.0, 2),
    (106, 8.9, 3);

-------------------------------------------------------------Part – A:----------------------------------------------
--1. Display details of students who are from computer department.
SELECT *
FROM STUDENT_DATA
WHERE DID=(select DID from DEPARTMENT where DName='Computer')

--2. Displays name of students whose SPI is more than 8.
SELECT NAME
FROM STUDENT_DATA
WHERE Rno IN(SELECT Rno FROM ACADEMIC WHERE SPI>8)

--3. Display details of students of computer department who belongs to Rajkot city.
SELECT *
FROM STUDENT_DATA
WHERE DID IN (SELECT DID FROM DEPARTMENT WHERE DName='Computer') AND City='RAJKOT'

--4. Find total number of students of electrical department.
SELECT COUNT(*)AS NO_OF_STUDENT
FROM STUDENT_DATA
WHERE DID IN(SELECT DID FROM DEPARTMENT WHERE DNAME='electrical')

--5. Display name of student who is having maximum SPI.
SELECT NAME
FROM STUDENT_DATA
WHERE RNO = (
    SELECT RNO
    FROM ACADEMIC
    WHERE SPI = (SELECT MAX(SPI) FROM ACADEMIC)
);


--6. Display details of students having more than 1 backlog.
SELECT *
FROM STUDENT_DATA
WHERE RNO IN (
    SELECT RNO
    FROM ACADEMIC
    WHERE BKLOG IN(SELECT BKLOG FROM ACADEMIC WHERE BKLOG>1)
);

------------------------------------------------------------------Part – B:------------------------------------------
--1. Display name of students who are either from computer department or from mechanical department.
SELECT NAME
FROM STUDENT_DATA
WHERE DID IN(SELECT DID FROM DEPARTMENT WHERE DName IN('computer','mechanical'))

--2. Display name of students who are in same department as 102 studying in.
SELECT NAME
FROM STUDENT_DATA
WHERE DID = (
    SELECT DID
    FROM STUDENT_DATA
    WHERE RNO = 102
);

-------------------------------------------------------------------Part – C:----------------------------------------------
--1. Display name of students whose SPI is more than 9 and who is from electrical department.
SELECT Name
FROM STUDENT_DATA
WHERE RNO IN (SELECT Rno FROM ACADEMIC WHERE SPI>9) AND DID IN (SELECT DID FROM DEPARTMENT WHERE DName='electrical')

--2. Display name of student who is having second highest SPI.
SELECT NAME
FROM STUDENT_DATA
WHERE RNO = (SELECT RNO FROM ACADEMIC WHERE SPI = (
            SELECT MAX(SPI) FROM ACADEMIC WHERE SPI < ( SELECT MAX(SPI) FROM ACADEMIC)
    )
);
 
--3. Display city names whose students SPI is 9.2
SELECT CITY
FROM STUDENT_DATA
WHERE Rno=(SELECT Rno FROM ACADEMIC WHERE SPI=9.2)

--4. Find the names of students who have more than the average number of backlogs across all students.
SELECT NAME
FROM STUDENT_DATA
WHERE Rno IN(SELECT RNO FROM ACADEMIC WHERE SPI >(SELECT AVG(SPI)FROM ACADEMIC))

--5. Display the names of students who are in the same department as the student with the highest SPI.
SELECT NAME
FROM STUDENT_DATA
WHERE DID = (
    SELECT DID
    FROM STUDENT_DATA
    WHERE RNO = (
        SELECT RNO
        FROM ACADEMIC
        WHERE SPI = (
            SELECT MAX(SPI) FROM ACADEMIC
        )
    )
);

