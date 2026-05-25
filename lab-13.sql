 use Bsc_Honers_520;
select *from  Author;
select *from Publisher;
select *from Book;



------------------------------------------------------Part – A:-------------------------------------------------------------
--1. List all books with their authors.
select B.Title,A.AuthorName 
from Book B join Author A
on B.AuthorID=A.AuthorID

--2. List all books with their publishers.
select B.Title,P.PublisherName 
from Book B join Publisher P
on B.PublisherID=P.PublisherID

--3. List all books with their authors and publishers.
select B.Title,A.AuthorName,P.PublisherName
from Book B join Author A
on B.AuthorID=A.AuthorID
join Publisher P
on B.PublisherID=P.PublisherID 

--4. List all books published after 2010 with their authors and publisher and price.
select B.Title,A.AuthorName,P.PublisherName,B.Price,B.PublicationYear
from Book B join Author A
on B.AuthorID=A.AuthorID
join Publisher P
on B.PublisherID=P.PublisherID
where B.PublicationYear >2010

--5. List all authors and the number of books they have written.
select A.AuthorName,COUNT(B.Title) as COUNT
from Book B join Author A
on B.AuthorID=A.AuthorID
group by A.AuthorName

--6. List all publishers and the total price of books they have published.
select P.PublisherName ,SUM(B.Price)
from Book B join Publisher P
on B.PublisherID=P.PublisherID
group by P.PublisherName

--7. List authors who have not written any books.
select A.AuthorName 
from Book B join Author A
on B.AuthorID=A.AuthorID
where B.Title is Null

--8. Display total number of Books and Average Price of every Author.
select A.AuthorName ,COUNT(B.Title)as Count,AVG(B.Price)as Avg
from Book B join Author A
on B.AuthorID=A.AuthorID
group by A.AuthorName

--9. lists each publisher along with the total number of books they have published, sorted from highest to lowest.
select P.PublisherName,COUNT(B.Title)as total
from Book B join Publisher P
on B.PublisherID=P.PublisherID
group by P.PublisherName
order by COUNT(B.Title) Desc;

--10. Display number of books published each year.
select  PublicationYear,COUNT(Title)
from Book
group by PublicationYear;

--------------------------------------------------------------------Part – B:-------------------------------------------
--1. List the publishers whose total book prices exceed 500, ordered by the total price.
select P.PublisherName,SUM(B.Price) 
from Book B join Publisher P
on B.PublisherID=P.PublisherID
group by P.PublisherName
having SUM(B.Price)>500
order by SUM(B.Price)

--2. List most expensive book for each author, sort it with the highest price.
select A.AuthorName ,MAX(B.Price)
from Book B join Author A
on B.AuthorID=A.AuthorID
group by A.AuthorName
order by MAX(B.Price) desc

-------------------------------------Part – C: Create table as per following schema with proper validation and try to insert data which violate your validation.--------------------------------
--1. Emp_info(Eid, Ename, Did, Cid, Salary, Experience)
create table Emp_info(
Eid int,

);

--Dept_info(Did, Dname)
--City_info(Cid, Cname, Did))
--District(Did, Dname, Sid)
--State(Sid, Sname, Cid)
--Country(Cid, Cname)
--2. Insert 5 records in each table.
--3. Display employeename, departmentname, Salary, Experience, City, District, State and country of all employees.