use Bsc_Honers_520
create table STUDENT(
StuID INT,
FirstName VARCHAR(25),
LastName VARCHAR(25),
Website VARCHAR(50),
City VARCHAR(25),
Address VARCHAR(100),
)
insert into STUDENT values(1011, 'Keyur', 'Patel', 'techonthenet.com','Rajkot','A-303 ''Vasant Kunj'', Rajkot'),
(1022 ,'Hardik', 'Shah', 'digminecraft.com', 'Ahmedabad', 'Ram Krupa, Raiya Road'),
(1033 ,'Kajal', 'Trivedi', 'bigactivities.com', 'Baroda', 'Raj bhavan plot, near garde'),
(1044 ,'Bhoomi', 'Gajera', 'checkyourmath.com','Ahmedabad','''Jig’s Home'', Narol'),
(1055, 'Harmit','Mitel', '@me.darshan.com', 'Rajkot', 'B-55, Raj Residency'),
(1066,'Ashok', 'Jani', NULL ,'Baroda', 'A502 Club House Building');
-----------------------------------------------From the above given tables perform the following queries (LIKE Operation):---------------------------------------------------
--1. Display the name of students whose name starts with ‘k’.
select *
from STUDENT
where FirstName like 'k%'

--2. Display the name of students whose name consists of five characters.
select FirstName
from STUDENT
where FirstName like '_____'

--3. Retrieve the first name & last name of students whose city name ends with ‘a’ & contains six characters.
select firstname , lastname
from STUDENT 
where City like '%a'

--4. Display all the students whose last name ends with ‘tel’.
select lastname
from STUDENT
where LastName like '%tel'

--5. Display all the students whose first name starts with ‘ha’ & ends with‘t’.
select firstname
from STUDENT
where FirstName like 'ha%t'

--6. Display all the students whose first name starts with ‘k’ and third character is ‘y’.
select firstname
from STUDENT
where FirstName like 'k_y%'

--7. Display the name of students having no website and name consists of five characters.
select firstname
from STUDENT
where Website is null and FirstName like '_____'

--8. Display all the students whose last name consist of ‘jer’.
select Lastname
from STUDENT
where LastName like '%jer%'

--9. Display all the students whose city name starts with either ‘r’ or ‘b’.
select firstname
from STUDENT
where City like '[r,b]%'

--10. Display all the name students having websites.
select firstname
from STUDENT
where Website is not null

--11. Display all the students whose name starts from alphabet A to H.
select firstname
from STUDENT
where FirstName like '[a-h]%'

--12. Display all the students whose name’s second character is vowel.
select firstname
from STUDENT
where FirstName like '_[a,e,i,o,u]%'

--13. Display the name of students having no website and name consists of minimum five characters.
select firstname
from STUDENT
where Website is null and FirstName like '_____%'

--14. Display all the students whose last name starts with ‘Pat’.
select firstname
from STUDENT
where LastName like 'pat%'

--15. Display all the students whose city name does not starts with ‘b’.
select firstname
from STUDENT
where City not like 'b%'

--16. Display all the students whose student ID ends with digit.
select firstname
from STUDENT
where StuID like '%[1-9]'

--17. Display all the students whose address does not contain any digit.
select firstname
from STUDENT
where Address not like '%[1-9]%'

--18. Find students whose first name starts with 'B', last name ends with 'A', and their website contains either'math' or 'science'. Ensure that their city does not start with 'B'.
select firstname
from STUDENT
where FirstName like 'b%'and Lastname like '%a' and (Website like '%[math]%'or website like '%[science]%') and   City not like 'b%'

--19. Retrieve students who have 'Shah' in their last name and whose city ends with 'd'. Additionally, their website should be either null or contain 'com'.
select firstname
from STUDENT
where LastName like 'shah' and City like '%d' and (Website is null or Website like '%com%')

--20. Select students whose first and second character is a vowel. Their city should start with 'R' and they must have a website containing '.com'.
select firstname
from STUDENT
where FirstName like '[a,e,i,o,u][a,e,i,o,u]%' and City like 'r%' and Website like '%.com%'


-----------------------------------------------------------------------Part – B---------------------------------------------------------------------------
--1. Display all the students whose name’s second character is vowel and of and start with H.
select firstname
from STUDENT
where FirstName like 'h[a,e,i,o,u]%'

--2. Display all the students whose last name does not ends with ‘a’.
select firstname
from STUDENT
where LastName not like '%a'

--3. Display all the students whose first name starts with consonant.
select firstname
from STUDENT
where FirstName not like '[a,e,i,o,u]%'

--4. Retrieve student details whose first name starts with 'K', last name ends with 'tel', and either their website contains 'tech' or they live in a city starting with 'R'.
select *
from STUDENT
where FirstName like 'k%' and LastName like '%tel' and (Website like '%tech%' or City like 'r%')

--5. Retrieve students whose address contains a hyphen '-' and whose city starts with either 'R' or 'B'. They must have a website that ends with '.com' and their first name should not start with 'A'.
select firstname
from STUDENT
where Address like '%-%' and City like '[r,b]%' and Website like '%.com' and FirstName  not like'a%'

----------------------------------------------------------------------------------Part – C-----------------------------------------------------
--1. Display all the students whose address contains single quote or double quote.
select firstname
from STUDENT
where Address like '%[''"]%'

--2. Find students whose city does not contain the letter 'S' and their address contains either single or double quotes. Their last name should start with 'P' and they must have a website that contains 'on'.
select firstname
from STUDENT
where City not like '%s%' and Address like '%[''"]%' and LastName like 'p%' and Website like '%on'