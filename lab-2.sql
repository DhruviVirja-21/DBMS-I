create database Bsc_Honers_520
use Bsc_Honers_520
----1
create table deposit(
ACTNO INT,
CNAME VARCHAR(50),
BNAME VARCHAR(50),
AMOUNT DECIMAL(8,2),
ADATE DATETIME
)
insert into deposit values(101, 'ANIL', 'VRCE', 1000.00,'1995-3-1' ),
                          (102,'SUNIL','AJNI', 5000.00,' 2096-4-1'),
						  (103,' MEHUL', 'KAROLBAGH', 3500.00,'2095-11-17'),
						  (104,' MADHURI',' CHANDI', 1200.00,' 2095-12-17'),
						  (105,' PRAMOD ','M.G. ROAD', 3000.00,'2096-3-27'),
						  (106,' SANDIP' ,'ANDHERI', 2000.00, '2096-3-31'),
						  (107, 'SHIVANI' ,'VIRAR', 1000.00, '2095-9-5'),
						  (108, 'KRANTI',' NEHRU PLACE', 5000.00,'2095-7-2'),
						  (109,' MINU',' POWAI', 7000.00, '2095-8-10')
select *
from deposit

------2
create table branch(
BNAME VARCHAR(50),
CITY VARCHAR(50)
)
insert into branch values('VRCE',' NAGPUR'),
                         ('AJNI',' NAGPUR'),
                         ('KAROLBAGH',' DELHI'),
                        ('CHANDI',' DELHI'),
                       ('DHARAMPETH',' NAGPUR'),
                        ('M.G. ROAD',' BANGLORE'),
                        ('ANDHERI',' BOMBAY'),
                         ('VIRAR',' BOMBAY'),
                        ('NEHRU PLACE',' DELHI'),
                        ('POWAI',' BOMBAY')
select *
from branch

-------3
create table CUSTOMERS(
CNAME VARCHAR(50),
CITY VARCHAR(50)
)
insert into CUSTOMERS values('ANIL',' CALCUTTA'),
('SUNIL',' DELHI'),
('MEHUL',' BARODA'),
('MANDAR',' PATNA'),
('MADHURI',' NAGPUR'),
('PRAMD',' NAGPUR'),
('SANDIP',' SURAT'),
('SHIVANI ','BOMBAY'),
('KRANTI',' BOMBAY'),
('NAREN',' BOMBAY')
select *
from CUSTOMERS

----------4
create table BORROW(
LOANNO INT,
CNAME VARCHAR(50),
BNAME VARCHAR(50),
AMOUNT DECIMAL(8,2))insert into BORROW values(201, 'ANIL',' VRCE', 1000.00),
(206,' MEHUL',' AJNI', 5000.00),
(311, 'SUNIL', 'DHARAMPETH' ,3000.00),
(321 ,'MADHURI',' ANDHERI', 2000.00),
(375 ,'PRAMOD', 'VIRAR', 8000.00),
(481, 'KRANTI' ,'NEHRU PLACE', 3000.00)
select *
from BORROW
