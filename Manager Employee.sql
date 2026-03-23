create database Office;
use Office;
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100) NOT NULL,
    ManagerID INT,
    Salary DECIMAL(10, 2),
    Department VARCHAR(50),
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmpID)
);
INSERT INTO Employees (EmpID, EmpName, ManagerID, Salary, Department) VALUES
(1, 'Anbarasu', NULL, 180000, 'Executive'),
(2, 'Senthil', 1, 130000, 'Engineering'),
(3, 'Muthu', 1, 125000, 'Marketing'),
(4, 'Karthik', 2, 95000, 'Engineering'),
(5, 'Selvam', 2, 90000, 'Engineering'),
(6, 'Muthu', 3, 85000, 'Marketing'),
(7, 'Arivu', 3, 82000, 'Marketing');

-- List employees along with their manager name.
select e.EmpName as EmployeeName,m.EmpName as MangerNAme
from Employees e left join Employees m on e.ManagerID=m.EmpID;

-- Find employees who do not have a manager (top-level manager/CEO).
select e.EmpName as CEO from Employees e
where ManagerID is null;

-- Find all managers (employees who manage at least one employee).
select m.EmpName as MangerName,count(e.EmpID) as EmpCount
from Employees e inner join Employees m on e.ManagerID=m.EmpID
group by m.EmpID,m.EmpName
having count(e.EmpID)>1;

-- . Find employees who are not managers.

select e.EmpName as EmployeeName
from Employees e left join Employees m on e.EmpID=m.ManagerID
where m.ManagerID is null;

-- Count number of employees under each manager.

select m.EmpName as MangerName,count(e.EmpID) as EmpCount
from Employees e inner join Employees m on e.ManagerID=m.EmpID
group by m.EmpID,m.EmpName;

-- Find managers who manage more than 2 employees.

INSERT INTO Employees (EmpID, EmpName, ManagerID, Salary, Department) VALUES
(8, 'Deepak', 1, 110000, 'Executive'),
(9, 'Balan', 1, 140000, 'Engineering'),
(10, 'Inba', 9, 70000, 'Engineering'),
(11, 'Jaya', 9, 72000, 'Engineering'),
(12, 'Kavin', 9, 68000, 'Engineering');

select m.EmpName as MangerName,count(e.EmpID) as EmpCount
from Employees e inner join Employees m on e.ManagerID=m.EmpID
group by m.EmpID,m.EmpName
having count(e.EmpID)>2;

-- Find employees who earn more than their manager.

select
    e.EmpName as EmployeeName, 
    e.Salary as EmployeeSalary
from Employees e
inner join Employees m on e.ManagerID = m.EmpID
where e.Salary > m.Salary;

INSERT INTO Employees (EmpID, EmpName, ManagerID, Salary, Department) VALUES
(13, 'Ravi', 1, 150000, 'Marketing'),
(14, 'Arivu', 13, 160000, 'Marketing');

-- Find employees working in the same department as their manager.

select
    e.EmpName as EmployeeName, 
    e.Department as Department,
    m.EmpName as ManagerName
from Employees e
inner join Employees m on e.ManagerID = m.EmpID
where e.Department=m.Department;

-- Find employees whose manager earns more than 80,000.


select
    e.EmpName as EmployeeName,
    m.EmpName as ManagerName,
    m.Salary as ManagerSalary
from Employees e
inner join Employees m on e.ManagerID = m.EmpID
where m.Salary>80000;

-- Find the highest paid employee under each manager.

select m.EmpName as MangerName,max(e.Salary) as EmployeeSalary
from Employees e inner join Employees m on e.ManagerID=m.EmpID
group by m.EmpID,m.EmpName;

-- Find the second highest salary employee under each manager.

select m.EmpName as ManagerName,max(e.Salary) as secondhighestsalary
from Employees e
join Employees m on e.ManagerID = m.EmpID
where e.Salary < (
    select max(s.Salary)
    from Employees s
    where s.ManagerID = e.ManagerID
)
group by m.EmpID, m.EmpName;

-- Find employees reporting to 'Balan'.

select e.EmpName as EmployeeName
from Employees e join Employees m on e.ManagerID=m.EmpID
where e.ManagerID=9;

-- Find employees under Ravi including second-level hierarchy.

select e1.EmpName as level_1_report,e2.EmpName as level_2_report
from Employees m
left join Employees e1 on m.EmpID = e1.ManagerID
left join Employees e2 on e1.EmpID = e2.ManagerID
where m.EmpName = 'Ravi';

-- Find managers who earn less than the average salary of their team.

select m.EmpName as Manager, m.Salary as ManagerSalary, avg(e.Salary) as TeamAvg
from Employees e
join Employees m on e.ManagerID = m.EmpID
group by m.EmpID, m.EmpName, m.Salary
having m.Salary < avg(e.Salary);

-- Find the manager who has the largest team.

select m.EmpName as ManagerName, count(e.EmpID) as TeamSize
from Employees e
join Employees m on e.ManagerID = m.EmpID
group by m.EmpID, m.EmpName
order by TeamSize desc
limit 1;