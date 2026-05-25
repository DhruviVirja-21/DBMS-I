use Bsc_Honers_520
-------------------------------------------------------------------part-A(Alter, Rename Operation)------------------------------------------------------------
--1. Add two more columns City VARCHAR (20) and Pincode INT.
alter table deposit
add city varchar(20),pincode int

--2. Add column state VARCHAR(20).
alter table deposit
add state varchar(20)

--3. Change the size of CNAME column from VARCHAR (50) to VARCHAR (35).
alter table deposit
alter column CNAME varchar(35)

--4. Change the data type DECIMAL to INT in amount Column.
alter table deposit
alter column AMOUNT int

--5. Delete Column City from the DEPOSIT table.
alter table deposit
drop column city

--6. Rename Column ActNo to ANO.
sp_rename 'deposit.ACTNO' ,'ANO'

--7. Change name of table DEPOSIT to DEPOSIT_DETAIL
sp_rename 'deposit' ,'DEPOSIT_DETAIL'

------------------------------------------------------------------------Part – B:-----------------------------------------------------------
--1. Rename Column ADATE to AOPENDATE OF DEPOSIT_DETAIL table.
sp_rename 'DEPOSIT_DETAIL.ADATE' ,'AOPENDATE'

--2. Delete Column AOPENDATE from the DEPOSIT_DETAIL table.
alter table DEPOSIT_DETAIL
drop column AOPENDATE

--3. Rename Column CNAME to CustomerName.
sp_rename 'DEPOSIT_DETAIL.CNAME' ,'CustomerName'

--4. Add Column country.
alter table DEPOSIT_DETAIL
add country varchar(20)

select *
from DEPOSIT_DETAIL


--------------------------------------------------------------------Part – C:--------------------------------------------------------------------------
create table STUDENT_DETAIL(
Enrollment_No VARCHAR(20),
Name VARCHAR(25),
CPI DECIMAL(5,2),
Birthdate DATETIME
)
select *from STUDENT_DETAIL
--1. Add two more columns City VARCHAR (20) (Not null) and Backlog INT (Null).
alter table STUDENT_DETAIL
add city varchar(20) not null

alter table STUDENT_DETAIL
add backlog int

--2. Add column department VARCHAR (20) Not Null.
alter table STUDENT_DETAIL
add department varchar(20) not null

--3. Change the size of NAME column of student_detail from VARCHAR (25) to VARCHAR (35).
alter table STUDENT_DETAIL
alter column Name varchar(35)

--4. Change the data type DECIMAL to INT in CPI Column.
alter table STUDENT_DETAIL
alter column CPI int

--5. Delete Column City from the student_detail table.
alter table STUDENT_DETAIL
drop column city 

--6. Rename Column Enrollment_No to ENO.
SP_rename 'STUDENT_DETAIL.Enrollment_No','ENO'

--7. Change name of table student_detail to STUDENT_MASTER.
sp_rename 'STUDENT_DETAIL','STUDENT_MASTER'


-----------------------------------------------DELETE, Truncate, Drop Operation--------------------------------------------------
-------------------------------------------------------part-a----------------------------------------------------------
--1. Delete all the records of DEPOSIT_DETAIL table having amount less than and equals to 4000.
delete from DEPOSIT_DETAIL
where amount<=4000

--2. Delete all the accounts CHANDI BRANCH.
delete from DEPOSIT_DETAIL
where BNAME='CHANDI'

--3. Delete all the accounts having account number (ANO) is greater than 102 and less than 105.
delete from DEPOSIT_DETAIL
where ANO between 102 and 105

--4. Delete all the accounts whose branch is ‘AJNI’ or ‘POWAI’
delete from DEPOSIT_DETAIL
where BNAME='ajni' or BNAME='powal'

--5. Delete all the accounts whose account number is NULL.
delete from DEPOSIT_DETAIL
where ANO is null

--6. Delete all the remaining records using Delete command.
delete from DEPOSIT_DETAIL

--7. Delete all the records of Deposit_Detail table. (Use Truncate)
truncate table DEPOSIT_DETAIL

--8. Remove Deposit_Detail table. (Use Drop)drop table DEPOSIT_DETAIL------------------------------------------------------------part-b----------------------------------------------------------------------------------create table EMPLOYEE_MASTER(EmpNo INT,
EmpName VARCHAR(25),
JoiningDate DATETIME,
Salary DECIMAL (8,2),
City VARCHAR(20))insert into EMPLOYEE_MASTER values(101 ,'Keyur', '2005-1-02', 12000.00, 'Rajkot'),
(102, 'Hardik', '2015-2-04', 14000.00, 'Ahmedabad'),
(103 ,'Kajal', '2014-3-06', 15000.00,'Baroda'),
(104, 'Bhoomi', '2023-6-05', 12500.00, 'Ahmedabad'),
(105 ,'Harmit' ,'2015-2-04', 14000.00, 'Rajkot'),
(106 ,'Mitesh', '2025-9-01' ,5000.00, 'Jamnagar'),
(107, 'Meera', Null, 7000.00, 'Morbi'),
(108, 'Kishan','2006-2-03',10000.00, NULL);select *from EMPLOYEE_MASTER--1. Delete all the records of Employee_MASTER table having salary greater than and equals to 14000.
delete from EMPLOYEE_MASTER
where Salary>=14000

--2. Delete all the Employees who belongs to ‘RAJKOT’ city.
delete from EMPLOYEE_MASTER
where City='rajkot'

--3. Delete all the Employees who joined after 1-1-2007.
delete from EMPLOYEE_MASTER
where  JoiningDate>'2007-01-01'

--4. Delete the records of Employees whose joining date is null and Name is not null.
delete from EMPLOYEE_MASTER
where JoiningDate is null

--5. Delete the records of Employees whose salary is 50% of 20000.
delete from EMPLOYEE_MASTER
where Salary=(20000*0.5)

--6. Delete the records of Employees whose City Name is not empty.
delete from EMPLOYEE_MASTER
where city is not null

--7. Delete all the records of Employee_MASTER tabdelete from EMPLOYEE_MASTER