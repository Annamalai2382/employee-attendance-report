create database sql_project
use sql_project;

create table department(deptid int primary key,deptname varchar(50));
create table employee(empid int primary key,empname varchar(50),deptid int,salary decimal(10,2),joindate date,foreign key(deptid) references department(deptid));
create table attendance(empid int,tdate date,status varchar(10),foreign key(empid) references employee(empid));
create table leave_request(leaveid int primary key,empid int,from_date date,to_date date,reason varchar(100),foreign key(empid) references employee(empid));
create table payroll(empid int,the_month varchar(10),basic_salary decimal(10,2),deduction decimal(10,2),net_salary decimal(10,2),foreign key(empid)references employee(empid));

insert into department values(1,'IT'),(2,'HR');
insert into employee values(101,'arun',1,50000,'2023-03-01'),(102,'sneha',2,45000,'2023-05-10');
insert into attendance values(101,'2025-01-01','present'),(101,'2025-01-02','absent'),(102,'2025-01-01','present');
insert into leave_request values(1,101,'2025-01-02','2025-01-02','i want one day y bcz i am having family reunion');
insert into payroll values(101,'jan-2025',50000,2000,48000),(102,'jan-2025',45000,1500,43500),(101,'feb-2025',50000,3000,47000),(102,'feb-2025',45000,1000,44000);

#count present days
select e.empname,count(a.status) as present_days from employee as e join attendance as a on a.empid=e.empid where a.status='present' group by e.empname;

#employee count
select d.deptname,count(e.empid) from department as d join employee as e on e.deptid=d.deptid group by d.deptname;

#employees with highest leave request
select e.empname,count(l.leaveid) as no_of_days_taken_leave from employee as e join leave_request as l on l.empid=e.empid group by e.empname;

#salary report
select e.empname,p.the_month,p.net_salary from payroll as p join employee as e on e.empid=p.empid;

#employee attendance report
create view employee_attendance_report as 
select e.empname,a.tdate,a.status,d.deptname from attendance as a join employee as e on a.empid=e.empid
join department as d on e.deptid=d.deptid;
