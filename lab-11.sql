USE Bsc_Honers_520;

create table STU_INFO (
Rno int primary key,
Name varchar(20),
Branch varchar(20)
)
INSERT INTO STU_INFO VALUES
(101, 'Raju','CE'),
(102, 'Amit','CE'),
(103, 'Sanjay','ME'),
(104, 'Neha','EC'),
(105, 'Meera','EE'),
(106, 'Mahesh','ME');


create table RESULT(
Rno int ,
SPI decimal(4,2)
)
INSERT INTO RESULT VALUES   (101, 8.75),
							(102, 9.2),
							(103, 7.6),
							(104, 8.2),
							(105, 7.0),
							(107 ,8.9 );


create table EMPLOYEE_MASTERS(
EmployeeNo varchar(5),
Name varchar(20),
ManagerNo varchar(5)
)
insert into EMPLOYEE_MASTERS values('E01','Tarun',NULL),
('E02','Rohan','E02'),
('E03','Priya','E01'),
('E04','Milan','E03'),
('E05','Jay','E01'),
('E06','Anjana','E04');


-----------------------------------------------------------------------Part – A:------------------------------------
--1. Combine information from student and result table using cross join or Cartesian product.
select *
from STU_INFO cross join RESULT

--2. Perform inner join on Student and Result tables.
select *
from STU_INFO S join RESULT R
on S.Rno=R.Rno

--3. Perform the left outer join on Student and Result tables.
select *
from STU_INFO S left join RESULT R
on S.Rno=R.Rno

--4. Perform the right outer join on Student and Result tables.
select *
from STU_INFO S right join RESULT R
on S.Rno=R.Rno

--5. Perform the full outer join on Student and Result tables.
select *
from STU_INFO S full join RESULT R
on S.Rno=R.Rno

--6. Display Rno, Name, Branch and SPI of all students.
select *
from STU_INFO S full join RESULT R
on S.Rno=R.Rno

--7. Display Rno, Name, Branch and SPI of CE branch’s student only.
select *
from STU_INFO S full join RESULT R
on S.Rno=R.Rno
where Branch='CE'

--8. Display Rno, Name, Branch and SPI of other than EC branch’s student only.
select *
from STU_INFO S full join RESULT R
on S.Rno=R.Rno
where Branch!='EC'

--9. Display average result of each branch.
select Branch , avg(SPI)as AVG
from STU_INFO S inner join RESULT R
on S.Rno=R.Rno
group by Branch

--10. Display average result of CE and ME branch.
select Branch , avg(SPI)as AVG
from STU_INFO S inner join RESULT R
on S.Rno=R.Rno
where Branch in('CE','ME')
group by Branch

--11. Display Maximum and Minimum SPI of each branch.
select Branch , MAX(SPI)as MAX,MIN(SPI) as min
from STU_INFO S inner join RESULT R
on S.Rno=R.Rno
group by Branch

--12. Display branch wise student’s count in descending order.
select Branch , count(*)as student
from STU_INFO S inner join RESULT R
on S.Rno=R.Rno
group by Branch
order by count(*) desc

--------------------------------------------------------------Part – B:---------------------------------------------------------
--1. Display average result of each branch and sort them in ascending order by SPI.
select Branch , avg(SPI)as AVG
from STU_INFO S inner join RESULT R
on S.Rno=R.Rno
group by Branch
order by avg(SPI)

--2. Display highest SPI from each branch and sort them in descending order.
select Branch , MAX(SPI)as MAX
from STU_INFO S inner join RESULT R
on S.Rno=R.Rno
group by Branch
order by MAX(SPI)desc

----------------------------------------------------Part – C:-----------------------------------------------------------------
--1. Retrieve the names of employee along with their manager’s name from the Employee table.select E.NAME as emp_name,M.namefrom EMPLOYEE_MASTERS E join EMPLOYEE_MASTERS Mon E.ManagerNo=M.EmployeeNo