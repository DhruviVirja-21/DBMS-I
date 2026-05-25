 use Bsc_Honers_520;
select *from DEPT;
select *from Person;

----------------------------------------------------Part – A:------------------------------------------
--1. Combine information from Person and Department table using cross join or Cartesian product.
select *
from DEPT cross join Person

--2. Find all persons with their department name
select PersonName,Depart_name
from DEPT  join Person
on DEPT.DepartmentId=Person.DepartmentId

--3. Find all persons with their department name & code.
select PersonName,Depart_name,Depart_code
from DEPT  join Person
on DEPT.DepartmentId=Person.DepartmentId 

--4. Find all persons with their department code and location.
select PersonName,Depart_code,Location
from DEPT  join Person
on DEPT.DepartmentId=Person.DepartmentId 

--5. Find the detail of the person who belongs to Mechanical department.
select*
from DEPT  join Person
on DEPT.DepartmentId=Person.DepartmentId
where DEPT.Depart_name='Mechanical'

--6. Final person’s name, department code and salary who lives in Ahmedabad city.
select PersonName,Salary,Depart_code
from DEPT full  join Person
on DEPT.DepartmentId=Person.DepartmentId
where Person.City='Ahmedabad'

--7. Find the person's name whose department is in C-Block.
select PersonName
from DEPT  join Person
on DEPT.DepartmentId=Person.DepartmentId
where DEPT.Location='C-Block'

--8. Retrieve person name, salary & department name who belongs to Jamnagar city.
select PersonName,Depart_name,Salary
from DEPT  join Person
on DEPT.DepartmentId=Person.DepartmentId 
where Person.City='Jamnagar'

--9. Retrieve person’s detail who joined the Civil department after 1-Aug-2001.
select*
from DEPT left join Person
on DEPT.DepartmentId=Person.DepartmentId
where DEPT.Depart_name='Civil' and JoiningDate>'2001-08-01'

--10. Display all the person's name with the department whose joining date difference with the current date is more than 365 days.
select PersonName,Depart_name
from DEPT  join Person
on DEPT.DepartmentId=Person.DepartmentId
where (GETDATE()-JoiningDate)>365

--11. Find department wise person counts.
select DEPT.Depart_name, COUNT(Person.PersonID)
from DEPT  join Person
on DEPT.DepartmentId=Person.DepartmentId
GROUP BY DEPT.Depart_name

--12. Give department wise maximum & minimum salary with department name.
select DEPT.Depart_name, max(Person.Salary)as MAX,MIN(Person.Salary)as MIN
from DEPT  join Person
on DEPT.DepartmentId=Person.DepartmentId
GROUP BY DEPT.Depart_name

--13. Find city wise total, average, maximum and minimum salary.
select City, max(Salary)as MAX,MIN(Salary)as MIN ,AVG(Salary)as AVG,SUM(salary)as TOTAL
from  Person
GROUP BY City

--14. Find the average salary of a person who belongs to Ahmedabad city.
select City, AVG(Salary)as AVG
from  Person
where City='Ahmedabad'
GROUP BY City

--15. Produce Output Like: <PersonName> lives in <City> and works in <DepartmentName> Department. (In single column)
select PersonName +' live in '+  City +' and works in '+Depart_name +'Department' as Data
from DEPT  join Person   
on DEPT.DepartmentId=Person.DepartmentId

--------------------------------------------------Part – B:-----------------------------------------------------------
--1. Produce Output Like: <PersonName> earns <Salary> from <DepartmentName> department monthly. (In
--single column)
--2. Find city & department wise total, average & maximum salaries.
--3. Find all persons who do not belong to any department.
--4. Find all departments whose total salary is exceeding 100000.
---------------------------------------------------------Part – C:-------------------------------------------------------
--1. List all departments who have no person.
--2. List out department names in which more than two persons are working.
--3. Give a 10% increment in the computer department employee’s salary. (Use Update)