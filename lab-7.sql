use Bsc_Honers_520
create table EMP(
EID  int,
EName varchar(30),
Department varchar(20),
Salary int,
JoiningDate DATETIME, 
City varchar(20),
Gender varchar(10)
)
insert into EMP VALUES 
(101, 'Rahul', 'Admin', 56000, '1990-01-01', 'Rajkot', 'Male'),
(102, 'Hardik', 'IT', 18000, '1990-09-25', 'Ahmedabad', 'Male'),
(103, 'Bhavin', 'HR', 25000, '1991-05-14', 'Baroda', 'Male'),
(104, 'Bhoomi', 'Admin', 39000, '1991-02-08', 'Rajkot', 'Female'),
(105, 'Rohit', 'IT', 17000, '1990-07-23', 'Jamnagar', 'Male'),
(106, 'Priya', 'IT', 9000, '1990-10-18', 'Ahmedabad', 'Female'),
(107, 'Bhoomi', 'HR', 34000, '1991-12-25', 'Rajkot', 'Female');

-------------------------------------------------------------part-1------------------------------------------------------
--1. Display the Highest, Lowest, Label the columns Maximum, Minimum respectively. 
select max(Salary) as maximum,MIN(Salary) as minimum
from EMP

--2. Display Total, and Average salary of all employees. Label the columns Total_Sal and Average_Sal, respectively.
select sum(Salary) as Total_Sal,avg(Salary) as Average_Sal
from EMP

--3. Find total number of employees of EMPLOYEE table. 
select COUNT(*) as  numberofemployees
from EMP

--4. Find highest salary from Rajkot city. 
select MAX(salary) as highestsalaryfromRajkot
from EMP
where City='Rajkot'

--5. Give maximum salary from IT department.
select MAX(salary) 
from EMP
where Department='it'

--6. Count employee whose joining date is after 8-feb-91.
select COUNT(*)
from EMP
where JoiningDate='1991-02-08'

--7. Display average salary of Admin department.
SELECT AVG(Salary) AS Avg_Salary_Admin
FROM EMP
WHERE Department = 'Admin';

--8. Display total salary of HR department.
SELECT SUM(Salary) AS Total_Salary_HR
FROM EMP
WHERE Department = 'HR';

--9. Count total number of cities of employee without duplication.
SELECT COUNT(DISTINCT City) AS Unique_City_Count
FROM EMP;

--10. Count unique departments.
SELECT COUNT(DISTINCT Department) AS Unique_Department_Count
FROM EMP;

--11. Give minimum salary of employee who belongs to Ahmedabad.
SELECT MIN(Salary) AS Min_Salary_Ahmedabad
FROM EMP
WHERE City = 'Ahmedabad';

--12. Find city wise highest salary.
SELECT City, MAX(Salary) AS Max_Salary
FROM EMP
GROUP BY City;

--13. Find department wise lowest salary. 
SELECT Department, MIN(Salary) AS Min_Salary
FROM EMP
GROUP BY Department;

--14. Display city with the total number of employees belonging to each city. 
SELECT City, COUNT(*) AS Total_Employees
FROM EMP
GROUP BY City;

--15. Give total salary of each department of EMP table. 
SELECT Department, SUM(Salary) AS Total_Salary
FROM EMP
GROUP BY Department;

--16. Give average salary of each department of EMP table without displaying the respective department name. 
SELECT AVG(Salary) AS Avg_Salary
FROM EMP
GROUP BY Department;


--17. Count the number of employees for each department in every city.
SELECT City, Department, COUNT(*) AS Employee_Count
FROM EMP
GROUP BY City, Department;


--18. Calculate the total salary distributed to male and female employees. 
SELECT Gender, SUM(Salary) AS Total_Salary
FROM EMP
GROUP BY Gender;

--19. Give city wise maximum and minimum salary of female employees. 
SELECT City, MAX(Salary) AS Max_Salary, MIN(Salary) AS Min_Salary
FROM EMP
WHERE Gender = 'Female'
GROUP BY City;

--20. Calculate department, city, and gender wise average salary.
SELECT Department, City, Gender, AVG(Salary) AS Avg_Salary
FROM EMP
GROUP BY Department, City, Gender;

------------------------------------------------------Part – B:---------------------------------------------------------- 
--1. Count the number of employees living in Rajkot. 
select COUNT(*)
from EMP
where City='rajkot';

--2. Display the difference between the highest and lowest salaries. Label the column DIFFERENCE.
select MAX(salary)-MIN(salary) as  DIFFERENCE
from EMP

--3. Display the total number of employees hired before 1st January, 1991.
select COUNT(EID)
from EMP
where JoiningDate<'1991-01-01'
----------------------------------------------------------Part – C:--------------------------------------------------- 
--1. Count the number of employees living in Rajkot or Baroda.
SELECT COUNT(*) AS employee_count
FROM EMP
WHERE city IN ('Rajkot', 'Baroda');

--2. Display the total number of employees hired before 1st January, 1991 in IT department.
SELECT COUNT(*) AS total_employees
FROM EMP
WHERE department = 'IT' AND JoiningDate < '1991-01-01';

--3. Find the Joining Date wise Total Salaries. 
SELECT JoiningDate, SUM(salary) AS total_salary
FROM EMP
GROUP BY JoiningDate
ORDER BY JoiningDate;

--4. Find the Maximum salary department & city wise in which city name starts with ‘R’. 
select  department,city, MAX(salary)
from EMP
where EName like 'r%'
GROUP BY Department,City