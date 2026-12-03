CREATE DATABASE IT_Support_System;
USE IT_Support_System;

CREATE TABLE EMPLOYEES(Employee_id INT PRIMARY KEY,
Employee_name VARCHAR(100),
Email VARCHAR(50) UNIQUE,
Department VARCHAR(100),
Phone VARCHAR(10)
);

CREATE TABLE Support_Agents(Agent_id INT PRIMARY KEY,
Agent_name VARCHAR(50),
Email VARCHAR(100),
Specialization VARCHAR(50)
);

CREATE TABLE Categories(Category_id INT PRIMARY KEY,
Category_name VARCHAR(50) UNIQUE,
Description VARCHAR(200)
);

CREATE TABLE TICKETS (
Ticket_id INT PRIMARY KEY,
Employee_id INT,
Agent_id INT,
Category_id INT,
Issue_title INT,
Description TEXT,
Priority VARCHAR(20),
Status VARCHAR(30),
Created_at DATETIME,
Resolved_at DATETIME,
FOREIGN KEY (Employee_id) REFERENCES Employees(Employee_id),
FOREIGN KEY (Agent_id) REFERENCES Support_Agents (Agent_id),
FOREIGN KEY (Category_id) REFERENCES Categories (Category_id)
);

ALTER TABLE Tickets
MODIFY COLUMN Issue_title
VARCHAR(150);

DESCRIBE Tickets;

CREATE TABLE Ticket_Updates(
Update_id INT PRIMARY KEY,
Ticket_id INT,
Updated_status VARCHAR(30),
Remarks TEXT,
Updated_at DATETIME,
FOREIGN KEY (Ticket_id) REFERENCES Tickets (Ticket_id)
);

SHOW TABLES;


INSERT INTO Employees
(Employee_id, Employee_name, Email, Department, Phone)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'IT', '9676543210'),
(2, 'Priya Verma', 'priya@gmail.com', 'HR', '9876543211'),
(3, 'Amit Patel', 'amit@gmail.com', 'Finance', '9876543212'),
(4, 'Neha Singh', 'neha@gmail.com', 'Sales', '9876543213'),
(5, 'Rohit Gupta', 'rohit@gmail.com', 'Marketing', '9876543214');


SELECT * FROM Employees;



USE IT_Support_System;

INSERT INTO Support_Agents
(Agent_id, Agent_name, Email, Specialization)
VALUES
(1, 'Aakash Mehta', 'aakash@company.com', 'Networking'),
(2, 'Sneha Joshi', 'sneha@company.com', 'Database'),
(3, 'Vikas Sharma', 'vikas@company.com', 'Hardware'),
(4, 'Pooja Verma', 'pooja@company.com', 'Software');


SELECT * FROM Support_Agents;


INSERT INTO Categories
(Category_id, Category_name, Description)
VALUES
(1, 'Hardware', 'Computer, Laptop and Printer Issues'),
(2, 'Software', 'Application and Software Issues'),
(3, 'Network', 'Internet and Network Connectivity Issues'),
(4, 'Login Issues', 'Username and Password Related Issues');


SELECT * FROM Categories;



USE IT_Support_System;

INSERT INTO Tickets
(ticket_id, employee_id, agent_id, category_id,
 issue_title, description, priority, status,
 created_at, resolved_at)

VALUES

(1, 1, 3, 1,
 'Laptop Not Working',
 'Employee laptop is not starting',
 'High', 'Resolved',
 '2026-11-01 09:00:00', '2026-11-01 11:00:00'),

(2, 2, 4, 2,
 'Application Not Opening',
 'Office application is not responding',
 'Medium', 'In Progress',
 '2026-11-02 10:30:00', NULL),

(3, 3, 1, 3,
 'Internet Connection Issue',
 'Internet connection is unstable',
 'High', 'Open',
 '2026-11-03 11:00:00', NULL),

(4, 4, 2, 4,
 'Unable to Login',
 'Employee cannot access company account',
 'High', 'Resolved',
 '2026-11-04 09:30:00', '2026-11-04 10:30:00'),

(5, 5, 3, 1,
 'Printer Not Working',
 'Office printer is not printing documents',
 'Low', 'Pending',
 '2026-11-05 12:00:00', NULL),

(6, 1, 4, 2,
 'Software Installation Error',
 'Software installation is failing',
 'Medium', 'In Progress',
 '2026-11-06 14:00:00', NULL);

SELECT * FROM Tickets;


SELECT
    t.Ticket_id,
    e.Employee_name,
    a.agent_name,
    c.category_name,
    t.issue_title,
    t.status
FROM Tickets t
INNER JOIN Employees e
    ON t.employee_id = e.employee_id
INNER JOIN Support_Agents a
    ON t.agent_id = a.agent_id
INNER JOIN Categories c
    ON t.category_id = c.category_id;


USE IT_Support_System;

INSERT INTO Ticket_Updates
(update_id, ticket_id, updated_status, remarks, updated_at)

VALUES

(1, 1, 'Open',
 'New laptop issue reported',
 '2026-11-01 09:00:00'),

(2, 1, 'In Progress',
 'Support agent started checking laptop',
 '2026-11-01 09:30:00'),

(3, 1, 'Resolved',
 'Laptop issue fixed successfully',
 '2026-11-01 11:00:00'),

(4, 2, 'Open',
 'Application issue reported',
 '2026-11-02 10:30:00'),

(5, 2, 'In Progress',
 'Checking application error',
 '2026-11-02 11:00:00'),

(6, 3, 'Open',
 'Internet issue reported',
 '2026-11-03 11:00:00'),

(7, 4, 'Open',
 'Login issue reported',
 '2026-11-04 09:30:00'),

(8, 4, 'Resolved',
 'Login access restored',
 '2026-11-04 10:30:00'),

(9, 5, 'Open',
 'Printer issue reported',
 '2026-11-05 12:00:00'),

(10, 6, 'Open',
 'Software installation issue reported',
 '2026-11-06 14:00:00'),

(11, 6, 'In Progress',
 'Software installation troubleshooting started',
 '2026-11-06 14:30:00');

SELECT * FROM Ticket_Updates;

-- sql query practice

USE IT_Support_System;


-- find all open tickets
SELECT * from tickets
where status = 'open';

select * from tickets
where status = 'resolved';

-- find high priority tickets
select * from tickets
where priority = 'high';

select status, count(ticket_id)
from tickets
group by status;

-- find tickets assigned to each agent.
select 
sa. agent_name,
t.ticket_id,
t.issue_title,
t.status
From Support_agents sa
join tickets t
on sa.agent_id = t.agent_id;


USE IT_Support_system;

SELECT * from Employees
where department = 'IT';

 SELECT * FROM Tickets
 WHERE created_at > '2026-11-05';


SELECT * FROM Tickets
WHERE Status != 'resolved';

SELECT count(ticket_id) from tickets
group by  status;

SELECT count(ticket_id) from tickets
group by priority;

SELECT count(employee_ID) from employees
group by Department;

SELECT 
sa.agent_name,
count(t.ticket_id) as total_tickets
from support_agents sa
join tickets t
on sa.agent_id = t.agent_id
group by
sa.agent_id, agent_name;

SELECT 
t.ticket_id,
e.employee_name
from tickets t
join employees e
on t.employee_id = e.employee_id;


SELECT 
t.ticket_id,
sa.agent_name
from tickets t
join support_agents sa
on t.agent_id = sa.agent_id;

SELECT 
e.employee_name,
t.issue_title
from employees e
join tickets t
on e.employee_id = t.employee_id;

SELECT
sa.agent_name,
t.status
from support_agents sa
join tickets t
on sa.agent_id = t.agent_id;

SELECT
e.employee_name,
sa.agent_name,
t.issue_title
from employees e
join tickets t
on e.employee_id = t.employee_id
join support_agents sa
on t.agent_id = sa.agent_id;

SELECT
t.ticket_id,
e.employee_name,
sa.agent_name,
t.status
from tickets t
join employees e
on t.employee_id = e.employee_id
join support_agents sa
on t.agent_id = sa.agent_id;

use it_support_system;

SELECT * FROM Employees;
SELECT employee_name, department from employees;
SELeCT distinct priority from tickets;

-- where clouse

SELECT updated_status from ticket_updates
where updated_status = 'open';

-- display all tickets whose status is open
select ticket_id from tickets
where status = 'open';

-- display all tickets whose priority is high table
select ticket_id
from tickets
where priority = 'high';

select employee_name from employees
where department = 'it';

select ticket_id from tickets
where status = 'resolved';

select employee_name from employees
where employee_name = 'rahul sharma';

select agent_name from support_agents
where specialization = 'database';

select ticket_id from tickets
where priority = 'medium';

select employee_name, employee_id from employees
where department = 'HR';

select ticket_id from tickets
where category_id = 1;

select ticket_id from tickets
where status = 'open' and priority = 'high';

select ticket_id from tickets
where status = 'open' and priority = 'pending';

select  * from tickets
where ticket_id between 2 and 5;

select ticket_id from tickets
where created_at = '2026-11-03';

select * from tickets 
where status != 'resolved';

select * from tickets 
where priority != 'low';

select * from Employees
where employee_id > 3;

select * from tickets
where status != 'open';

select employee_name from employees
where department = 'finance';

-- ORDER BY 													

SELECT * FROM Tickets
ORDER BY ticket_id ASC;

SELECT * FROM Employees
ORDER BY employee_name DESC;

SELECT * FROM Tickets
ORDER BY priority ASC;

SELECT Ticket_id from tickets
order by created_at DESC;

SELECT * FROM Support_agents
ORDER BY agent_name DESC;

SELECT * FROM Support_agents
ORDER BY agent_name ASC;

SELECT * FROM Tickets
ORDER BY priority desc;

select ticket_id, status from tickets
order by ticket_id desc;

-- where and order by
 
select * from tickets
where priority = 'high'
order by ticket_id desc;

select * from tickets
where status = 'open' 
order by ticket_id desc;

-- limit (specific no of recordes display karana)

SELECT * from tickets
limit 3;

select * from tickets
order by ticket_id desc 
limit 2;

-- display only 2 employees from the employees table
select employee_name from employees
limit 2;

select * from tickets
order by created_at desc
limit 2;

select * from employees
order by employee_name desc
limit 3;

-- distinct ( used to remove duplicate values)

select distinct department
from employees;

seleCt distinct priority
from tickets;

select distinct status 
from tickets
where status != 'resolved'
order by status asc;

SELECT DISTINCT Priority
FROM Tickets
WHERE priority != 'low'
ORDER BY priority desc;

SELECT DISTINCT Department 
FROM employees 
WHERE Department != 'hr'
ORDER BY department asc;

-- like operator ( we have used like when we want to search particullar word, pattern, latter in the column)
-- two type of symbols are used in like 1st % and 2nd is _ . 

select * from employees 
where employee_name LIKE 'R%';

select * from employees
where employee_name LIKE 'a%';

select * from tickets
where issue_title LIKE 'software%';

select * from support_agents
where agent_name LIKE 's%';

select * from support_agents
where agent_name LIKE 'r%';

-- BETWEEN (VALUE KO EK RANGE KE ANDAR SEARCH KARNE KE LIYE)

SELECT * FROM Tickets
WHERE Ticket_id BETWEEN 2 AND 5;

SELECT * FROM Tickets
WHERE ticket_id between 3 and 7;

SELECT * FROM Tickets
WHERE Created_at BETWEEN 2026-11-01 AND 2026-11-04;

-- IN OPERATOR 
SELECT * FROM Tickets
WHERE Status IN ('open', 'pending', 'resolved');

select * from tickets
where status = 'open'
or status = 'pending'
or status= 'resolved';

select * from employees
where department IN ('hr', 'IT', 'finance');

select * from tickets
where priority In ('high', 'low');

select * from tickets
where status in ('open', 'pending');

-- AGGREGATE FUNCTIONS (COUNT(), SUM(), AVG(), MIN(), MAX()) 
SELECT COUNT(*)
FROM EMPLOYEES;

SELECT COUNT(EMPLOYEE_NAME)
FROM EMPLOYEES;

SELECT COUNT(Ticket_id)
FROM tickets;

SELECT 
    COUNT(*)
FROM
    support_agents;

SELECT MAX(ticket_id)
from tickets;

SELECT MIN(ticket_Id)
from tickets;

select AVG(ticket_id)
from tickets;

SELECT SUM(TICKET_ID)
FROM tickets;

SELECT 
    ticket_id, status, COUNT(*)
FROM
    tickets
WHERE
    status = 'open'
GROUP BY ticket_id , status;

SELECT 
    COUNT(*)
FROM
    tickets
WHERE
    priority = 'high';

select avg(ticket_id) from tickets
where status = 'resolved';

SELECT 
    MAX(ticket_id)
FROM
    tickets
WHERE
    priority = 'medium';

SELECT 
    COUNT(employee_id)
FROM
    employees
WHERE
    department = 'it';

select count(*) from employees;

-- GROUP BY

USE IT_SUPPORT_SYSTEM;

SELECT EMPLOYEE_NAME, COUNT(*) FROM EMPLOYEES
GROUP BY EMPLOYEE_NAME;

SELECT Department, count(*) from employees
group by department;

select priority, count(*) from tickets
group by priority;

select status, count(*) from tickets
group by status;

select agent_id, count(*) from tickets
group by agent_id;

select ticket_id, count(*) from tickets
group by ticket_id;

select priority, max(ticket_id) from tickets
group by priority;

select status, min(ticket_id) from tickets
group by status;

select status, avg(ticket_id) from tickets
group by status;

-- HAVING CLAUSE WITH GROUP BY

seleCt status, count(*) as total
from tickets
group by status
having count(*) > 1;

select department, count(*) as employee
from employees
group by department
having count(*) > 1;

select agent_name, count(*) 
from support_agents
group by agent_name
having count(*) > 3;

SELECT 
    STATUS, COUNT(*)
FROM
    TICKETS
GROUP BY STATUS
HAVING COUNT(*) < 3;

SELECT AGENT_ID, COUNT(*) FROM TICKETS
GROUP BY AGENT_ID
HAVING COUNT(*) >= 2;

SELECT CATEGORY_ID, COUNT(*) FROM TICKETS
GROUP BY CATEGORY_ID
HAVING COUNT(*) >=1;


-- JOINS 

SELECT 
e.employee_name,
t.issue_title 
from employees e
Inner join tickets t
on e.employee_id = t.employee_id;

SELECT 
    e.employee_name, t.ticket_id
FROM
    employees e
        INNER JOIN
    tickets t ON e.employee_id = t.employee_id
ORDER BY t.ticket_id DESC;

select t.ticket_id, t.status, e.employee_name
from tickets t
Inner join employees e
on t.employee_id = e.employee_id 
order by t.ticket_id asc;

select e.employee_name, sa.agent_name, t.status
from employees e
inner join tickets t
on e.employee_id = t.employee_id
inner join support_agents sa
on t.agent_id = sa.agent_id;

select e.employee_name, t.issue_title, c.category_name
from employees e
inner join tickets t
on e.employee_id = t.employee_id
inner join categories c
on t.category_id = c.category_id;

select t.ticket_id, t.issue_title, tu.remarks
from tickets t
inner join ticket_updates tu
on t.ticket_id = tu.ticket_id;

select e.employee_name, t.priority
from employees e
inner join tickets t
on e.employee_id = t.employee_id;

select t.ticket_id,
su.agent_name,
e.employee_name,
t.issue_title
from employees e
inner join tickets t
on e.employee_id = t.employee_id
inner join support_agents su
on t.agent_id = su.agent_id;

SELECT 
    e.employee_name, su.agent_name, c.category_name
FROM
    tickets t
        INNER JOIN
    employees e ON t.employee_id = e.employee_id
        INNER JOIN
    support_agents su ON t.agent_id = su.agent_id
        INNER JOIN
    categories c ON t.category_id = c.category_id;



select t.ticket_id,
e.employee_name,
su.agent_name,
c.category_name,
t.status
	from tickets t
    inner join employees e
    on t.employee_id = e.employee_id
    inner join support_agents su
    on t.agent_id = su.agent_id
    inner join categories c
    on t.category_id = c.category_id;


USE IT_Support_system;

-- LEFT JOIN

insert into employees
(employee_id, employee_name, email, department, phone)
values
(6, 'karan singh', 'karansingh@gmail.com', 'IT', '987643216');

insert into employees
(employee_id, employee_name, email, department, phone)
values
(7, 'Aditya rai', 'aditya@gmail.com', 'BPS', '987876568'),
(8, 'Sneha parihar', 'sneha@gmail.com', 'Digital Marketing', '985876897'),
(9, 'Kancahn pandey', 'kanchan@gmail.com', 'Intern', '981768988'),
(10, 'Divyansh Rakeshiya', 'divyansh@gmail.com', 'Accountant', '987687768');


SELECT e.employee_name,
t.ticket_id
from employees e
Left JOin tickets t
on e.employee_id = t.employee_id;


SELECT e.employee_name,
t.ticket_id
from employees e
Inner JOin tickets t
on e.employee_id = t.employee_id;

SELECT e.employee_name,
t.ticket_id
from employees e
Right JOin tickets t
on e.employee_id = t.employee_id;

Insert into support_agents
(agent_id, agent_name, email, specialization)
values
(5, 'Aradhya Sharma', 'aradhya@gmail.com', 'cloud support'),
(6,'Sweta Kusheriya', 'sweta@gmail.com', 'Application Support'),
(7, 'Pari Pandya', 'pari@gmail.com', 'HR'),
(8, 'Santosh yadav', 'santosh@gmail.com', 'Software engineer');

INSERT INTO Categories 
(category_id, category_name, description)
values 
(5, 'cloud support', 'cloud related issues');

SELECT e.employee_name,
su.agent_name,
su.specialization
From Tickets t
Right join employees e
on t.employee_id = e.employee_id
Right join support_agents su
on t.agent_id = su.agent_id
where t.ticket_id is null;


select e.employee_name, 
t.ticket_id
From employees e
left join tickets t
on e.employee_id = t.employee_id;

select e.employee_name,
t.ticket_id
from employees e
left join tickets t
on e.employee_id = t.employee_id;

select su.agent_name,
t.ticket_id
from tickets t
right join support_agents su
on t.agent_id = su.agent_id;

select e.employee_name,
t.ticket_id
from employees e
left join tickets t
on e.employee_id = t.employee_id
where t.ticket_id is null;

select su.agent_name,
t.ticket_id
from tickets t
right join support_agents su
on t.agent_id = su.agent_id
where t.ticket_id is null;

SELECT 
    e.employee_name, su.agent_name, t.status
FROM
    Tickets t
        INNER JOIN
    Employees e ON t.employee_id = e.employee_id
        INNER JOIN
    Support_agents su ON t.agent_id = su.agent_id;


SELECT 
	e.employee_name, t.ticket_id, c.category_name
FROM 
		Employees e
			LEFT JOIN
        Tickets t
			ON e.employee_id = t.employee_id
            LEFT JOIN 
		Categories c
        ON t.category_id = c.category_id;
        
SELECT 
	c.category_name, t.ticket_id
FROM Categories c
	RIGHT JOIN 
    Tickets t
    ON c.category_id = t.category_id;
    
SELECT e.employee_name, t.ticket_id, t.priority
FROM employees e
INNER JOIN tickets t
ON e.employee_id = t.employee_id
WHERE t.priority = 'high';
    
  SELECT su.agent_name, t.ticket_id
  FROM tickets t
  INNER JOIN support_agents su
  ON t.agent_id = su.agent_id
  ORDER BY t.ticket_id DESC;
    
SELECT su.agent_name, t.ticket_id
FROM tickets t
RIGHT JOIN support_agents su
ON t.agent_id = su.agent_id;
    
SELECT e.employee_name, t.ticket_id
FROM employees e
LEFT JOIN tickets t
ON e.employee_id = t.employee_id;
    
 SELECT e.employee_name, t.ticket_id
FROM employees e
LEFT JOIN tickets t
ON e.employee_id = t.employee_id
WHERE t.ticket_id is null;
    
 SELECT e.employee_name, su.agent_name, t.status
 FROM tickets t
 INNER JOIN employees e
 ON t.employee_id = e.employee_id
 INNER JOIN support_agents su
 ON t.agent_id = su.agent_id;
    
  SELECT e.employee_name, t.ticket_id, c.category_name
  FROM employees e
  LEFT JOIN tickets t
  ON e.employee_id = t.employee_id
  LEFT JOIN categories c
  ON t.category_id = c.category_Id;
    
SELECT c.category_name, t.ticket_id
FROM   categories c
LEFT JOIN tickets t
ON c.category_id = t.category_id;
        
Use it_support_system;

SELECT e.employee_name, count(t.ticket_id) from employees e
LEFT JOIN tickets t
on t.employee_id = e.employee_Id
GROUP BY  e.employee_name;


SELECT su.agent_name, count(t.ticket_id) as total_tickets
FROM tickets t
INNER JOIN support_agents su
ON t.agent_id = su.agent_id
GROUP BY su.agent_name;

SELECT e.employee_name, e.department, t.status
FROM employees e
JOIN tickets t
ON e.employee_Id = t.employee_id
where t.status = "open";

SELECT c.category_name, count(t.ticket_id)
FROM categories c
LEFT JOIN tickets t
ON C.Category_id = t.category_id
GROUP BY c.category_name;

SELECT su.agent_name, MAX(t.priority) as highest_priority
FROM support_agents su
JOIN tickets t
ON su.agent_id = t.agent_id
GROUP BY su.agent_name;

SELECT su.agent_name, t.priority
FROM support_agents su
JOIN tickets t
ON su.agent_id = t.agent_id
WHERE t.priority = "High";

SELECT employee_name, count(ticket_id) FROM employees e
JOin tickets t
on e.employee_id = t.employee_id
group by e.employee_name
having count(t.ticket_id) >= 2;

SELECT su.agent_name, count(t.ticket_id)
FROM support_agents su
LEFT JOIN tickets t
ON su.agent_id = t.agent_id
GROUP BY su.agent_name
limit 3;

SELECT e.employee_name, t.issue_title, su.agent_name, t.status
FROM  employees e
JOIN tickets t
ON e.employee_id = t.employee_id
JOIN support_agents su
ON t.agent_id = su.agent_id
WHERE t.status = "in progess";

SELECT e.employee_name, count(t.ticket_id)
FROM employees e
LEFT JOIN tickets t
ON e.employee_id = t.employee_id
GROUP BY e.employee_name
ORDER BY count(t.ticket_id) desc;

SELECT c.category_name, t.ticket_id
FROM categories c
LEFT jOIN tickets t
on c.category_id = t.category_id
WHERE t.ticket_id is null;

SELECT 
    e.employee_name,
    su.agent_name,
    c.category_name,
    COUNT(t.ticket_id)
FROM
    tickets t
        JOIN
    employees e ON t.employee_id = e.employee_id
        JOIN
    support_agents su ON t.agent_id = su.agent_id
        JOIN
    categories c ON t.category_id = c.category_id
GROUP BY e.employee_name , su.agent_name , c.category_name;

use it_support_system;


-- SELF JOIN

ALTER TABLE employees
ADD COLUMN manager_id INT null;

SELECT * FROM employees;

UPDATE employees 
SET Manager_id = 1
WHERE employee_id in (2,3);

UPDATE employees 
SET manager_id = 2 
WHERE employee_id = 4;

UPDATE employees 
SET manager_id = null
WHERE employee_id in (1,5,6);

SELECT * FROM employees;

SELECT employee_id, employee_name, manager_id
FROM employees;

SELECT 
    e.employee_name AS employee, m.employee_name AS manager
FROM
    employees e
        JOIN
    employees m ON e.manager_id = m.employee_id;


-- SUBQURIES 

SELECT * FROM Employees
WHERE Employee_id IN (SELECT employee_id FROM tickets);

SELECT * FROM Employees
WHERE employee_id > (SELECT avg(employee_id)
FROM employees);

SELECT * FROM Tickets t 
WHERE 
	Case 
		WHEN priority = "High" THEN 3
        WHEN priority = "Medium" THEN 2
        WHEN priority = "Low" THEN 1
	END
    = (SELECT MAX(
				CASE
					WHEN priority = "high" THEN 3
                    WHEN Priority = "medium" THEN 2
                    WHEN priority = "low" THEN 1
	END
    )
    FROM TICKETS);
USE IT_support_system;    
SELECT * FROM employees;

SELECT * FROM employees 
WHERE employee_id = ( select employee_id from employees 
where employee_name = "rahul sharma");

SELECT * FROM employees 
WHERE employee_id IN ( SELECt employee_id FROM Tickets);

SELECT * FROM support_agents
WHERE agent_id = (SELECT agent_id FROM support_agents
WHERE agent_name = "Aakash Mehta");


SELECT * FROM employees
WHERE department = (SELECT department FROM employees 
WHERE employee_name = "priya verma");

SELECT * FROM Tickets 
WHERE ticket_id < (SELECT AVG(ticket_id) from tickets);

SELECT 
    *
FROM
    categories
WHERE
    category_id > (SELECT 
            category_id
        FROM
            categories
        WHERE
            category_name = 'hardware');

SELECT *
FROM Support_Agents
WHERE specialization = (
    SELECT specialization
    FROM Support_Agents
    WHERE agent_name = 'Vikas Sharma'
);

SELECT * FROM employees 
WHERE employee_id >= (
SELECT employee_id from employees 
WHERE employee_name = "Neha Singh"
);

SELECT 
	ticket_id,
    status,
    CASE
		WHEN status = "Resolved" THEN 'completed'
        WHEN status = 'Open' THEN 'Waiting'
        WHEN status = 'IN progress' THEN 'Work going on'
	END as ticket_message
    FROM tickets;

SELECT 
		ticket_id,
		priority,
	case 
		WHEN Priority = 'high' THEN 'Urgent'
        END as priority_message
        FROM tickets;
        
        

SELECT 
	ticket_id,
    status,
    CASE
		WHEN status = "Resolved" THEN 'completed'
        WHEN status = 'Open' THEN 'Waiting'
        WHEN status = 'IN progress' THEN 'Work going on'
	ELSE 'other status'
	END as ticket_message
    FROM tickets;
    
SELECT 
	ticket_id,
    priority,
    CASE 
		WHEN priority = 'high' THEN 'urgent'
        WHEN priority = 'medium' THEN 'normal'
        WHEN priority = 'low' THEN 'less'
	ELSE 'other'
    END as priority_level
    FROM tickets;
    
    
    SELECT 
	ticket_id,
    priority,
    CASE 
		WHEN priority = 'high' THEN 'urgent'
        WHEN priority = 'medium' THEN 'normal'
	ELSE 'other'
    END as priority_level
    FROM tickets;
            
            
            SELECT
    ticket_id,
    priority,
    status,
    CASE
        WHEN priority = 'High' AND status = 'Resolved'
        THEN 'High Priority Completed'

        WHEN priority = 'High' AND status = 'Open'
        THEN 'Urgent'

        ELSE 'Normal'
    END AS ticket_alert
FROM Tickets;
            
            
      SELECT
    ticket_id,
    priority,
    status,
    CASE
        WHEN priority = 'Medium' OR status = 'Pending'
        THEN 'Needs Attention'
    END AS ticket_alert
FROM Tickets;    
  
    
-- CASE WITH ORDER BY

SELECT ticket_id, priority, status
FROM tickets
ORDER BY 
	CASE 
		WHEN priority ='high' THEN 1
        when priority = 'medium ' then 2
        when priority = 'low' then 3
	ELSE 4 
    END ASC;
    
    use it_support_system;
    
-- CASE WITH AGGREGRATE FUNCTIONS
 SELECT 
    priority,
    COUNT(CASE
        WHEN priority = 'high' THEN 1
    END) AS high_priority_tickets
FROM
    tickets
GROUP BY priority
LIMIT 1;

SELECT 
    status,
    COUNT(CASE
        WHEN status = 'resolved' THEN 'done'
    END) AS solved
FROM
    tickets
GROUP BY status;

SELECT 
    status,
    COUNT(CASE
        WHEN status = 'open' THEN 'ok'
    END) AS status
FROM
    tickets
GROUP BY status;


SELECT 
    priority,
    COUNT(CASE
        WHEN priority = 'low' THEN 3
    END) AS priority_level
FROM
    tickets
GROUP BY priority
ORDER BY priority_level DESC
LIMIT 1;

SELECT 
    COUNT(*) AS total_tickets,
    COUNT(CASE
        WHEN status = 'resolved' THEN 1
    END) AS resolved_tickets
FROM
    tickets;

SELECT 
    COUNT(*) AS total_tickets,
    COUNT(CASE
        WHEN priority = 'high' THEN 1
    END) AS highest_priority_tickets,
    COUNT(CASE
        WHEN priority = 'low' THEN 3
    END) AS lowest_priority_tickets
FROM
    tickets;

SELECT 
    COUNT(*) AS total_tickets,
    COUNT(CASE
        WHEN status = 'open' THEN 'ok'
    END) AS open_tickets,
    COUNT(CASE
        WHEN status = 'resolved' THEN 'solve'
    END) AS solved_tickkets
FROM
    tickets;

SELECT 
    SUM(CASE 
		WHEN status = 'resolved' THEN 1
        Else 0
        END) AS resolved_tickets
        FROM tickets;
        
        
SELECT 
	SUM(CASE 
		WHEN status = 'open' then 1
        ELSE 0
        END) as open_status
        FROM tickets;
        
        
    -- EXISTS
	SELECT * FROM Employees e
    WHERE EXIsts(
    SELECT 1 FROM tickets t
    where t.employee_id = e.employee_id);
        

SELECT 
    *
FROM
    employees
WHERE
    employee_name LIKE 'a%';

SELECT 
    *
FROM
    tickets
ORDER BY created_at DESC
LIMIT 2;

SELECT 
    agent_name, COUNT(ticket_id)
FROM
    tickets t
        LEFT JOIN
    support_agents su ON t.agent_id = su.agent_id
GROUP BY agent_name;

SELECT 
    *
FROM
    tickets
WHERE
    priority IN ('high' , 'medium')
        AND status != 'resolved';


SELECT 
    employee_name, issue_title
FROM
    employees e
        JOIN
    tickets t ON e.employee_id = t.employee_id
WHERE
    e.employee_id IN (SELECT 
            employee_id
        FROM
            tickets
        GROUP BY employee_id
        HAVING COUNT(ticket_id) > 1);

SELECT 
    employee_name, department
FROM
    employees
WHERE
    department IN ('it' , 'hr');

SELECT 
    ticket_id, employee_name
FROM
    employees e
        JOIN
    tickets t ON e.employee_id = t.employee_id
ORDER BY created_at DESC;

SELECT 
    employee_name, COUNT(ticket_id)
FROM
    employees e
        LEFT JOIN
    tickets t ON e.employee_id = t.employee_id
GROUP BY employee_name;

SELECT 
    *
FROM
    employees
WHERE
    employee_id > (SELECT 
            AVG(employee_id)
        FROM
            employees);

SELECT 
    *
FROM
    tickets
WHERE
    ticket_id > (SELECT 
            AVG(ticket_id)
        FROM
            tickets); 


SELECT 
    employee_name, COUNT(t.ticket_id) AS total_tickets
FROM
    employees e
        LEFT JOIN
    tickets t ON e.employee_id = t.employee_id
WHERE
    t.ticket_id IS NULL
GROUP BY e.employee_id , e.employee_name;


select ticket_id,priority,status,
case 
when priority = 'high' then 'urgent'
when priority = 'medium' then 'normal'
when priority = 'low' then 'low attention'
else 'other' 
end as message
from tickets;


SELECT DISTINCT Priority
FROM Tickets
WHERE priority != 'low'
ORDER BY priority desc;

SELECT DISTINCT
    department, employee_name
FROM
    employees
ORDER BY employee_name ASC;

select * from employees
where employee_name like '%a%';

select * from tickets 
where created_at >= '2026-11-01' AND created_at < '2026-11-04';

select status, ticket_id,
case
when status = 'open' then 1
when status = 'penging' then 2
when status = 'progress' then 3
else 'other'
end as message
from tickets ;


SELECT * FROM tickets
WHERE status IN ('open' , 'pending', 'in progress');

select status, count(ticket_id)
from tickets
group by status;


SELECT 
    agent_name, COUNT(ticket_id) AS totl_tickets
FROM
    support_agents su
        JOIN
    tickets t ON su.agent_id = t.agent_id
GROUP BY su.agent_name , t.ticket_id
HAVING COUNT(t.ticket_id) > 1;


SELECT 
    e.employee_name, t.ticket_id, t.issue_title
FROM
    employees e
        LEFT JOIN
    tickets t ON e.employee_id = t.employee_id;

SELECT 
    su.agent_name, t.ticket_id
FROM
    support_agents su
        LEFT JOIN
    tickets t ON su.agent_id = t.agent_id;


SELECT 
    e.employee_name, m.employee_name AS manager_name
FROM
    employees e
        JOIN
    employees m ON e.manager_id = m.employee_id;


SELECT 
    *
FROM
    employees
WHERE
    employee_id > (SELECT 
            AVG(employee_id)
        FROM
            employees);


SELECT 
    ticket_id,
    priority,
    CASE
        WHEN priority = 'high' THEN 'urgent'
        WHEN priority = 'medium' THEN 'normal'
        WHEN priority = 'low' THEN 'low attention'
        ELSE 'other'
    END AS message
FROM
    tickets;

SELECT 
    employee_name, COUNT(ticket_id)
FROM
    employees e
        LEFT JOIN
    tickets t ON e.employee_id = t.employee_id
GROUP BY employee_name;


SELECT *
FROM employees
WHERE
    department = (SELECT 
            department
        FROM
            employees
        WHERE
            employee_name = 'rahul sharma');

SELECT 
    category_name, COUNT(ticket_id)
FROM
    categories c
        LEFT JOIN
    tickets t ON c.category_id = t.category_id
GROUP BY category_name;

SELECT 
    count(*) as total_tickets,
    COUNT(ticket_id),
    (CASE
        WHEN priority = 'high' THEN 1
    END) AS high_priority_tickets,
    (CASE
        WHEN priority = 'low' THEN 0
    END) AS lowest_priority_tickets
FROM
    tickets
GROUP BY priority;

use it_support_system;

SELECT 
    COUNT(ticket_Id) AS total_tickets,
    AVG(ticket_id) AS average_tickets,
    MIN(ticket_id) AS minimum_tickets,
    MAX(ticket_id) AS maxmim_tickets
FROM
    tickets;


# SQL Constraints and Commands

## 1. SQL Constraints

## **1. UNIQUE Constraint**
- Ensures that all values in a column are different.
- Duplicate values are not allowed.

**2. NOT NULL Constraint**
- Ensures that a column cannot contain NULL values.
- A value must be provided when inserting a record.

**3. DEFAULT Constraint**
- If you do not provide a value for a column while inserting a record, DEFAULT inserts its predefined value.

**4. CHECK Constraint**
- Allows only those values in a column that satisfy the specified condition.
- Example:
```sql
CHECK (age >= 18)
```
- This condition allows only ages greater than or equal to 18.

---

## 2. ALTER COMMAND

The ALTER command is used to modify the structure of an existing table.

**1. ADD COLUMN**
- Used to add a new column to an existing table.

**2. MODIFY COLUMN**
- Used to change the data type or other supported properties of an existing column.

**3. RENAME COLUMN**
- Used to change the name of an existing column.

**4. DROP COLUMN**
- Used to delete a particular column from a table.

---

## 3. DELETE COMMAND

- Used to delete specific records from a table.
- The WHERE clause is used to specify which records should be deleted.

Example:
```sql
DELETE FROM employees
WHERE employee_id = 101;
```

---

## 4. TRUNCATE COMMAND

- Used to delete all records from a table.
- The table structure remains unchanged.
- The WHERE clause cannot be used with TRUNCATE.

Example:
```sql
TRUNCATE TABLE employees;
```

---

## 5. DROP COMMAND

- Used to delete an entire table, including its records and structure.

Example:
```sql
DROP TABLE employees;
```

---

## 6. UPDATE COMMAND

- Used to modify existing records in a table.
- UPDATE, SET, and WHERE are used together to change specific values.

Example:
```sql
UPDATE employees
SET employee_name = 'Rahul'
WHERE employee_id = 101;
```
use it_support_system;


-- MYSQL VIEWS.(Virtual tables)
	CREATE VIEW open_tickets AS
    SELECT ticket_id, issue_title, priority, status
    FROM tickets
    WHERE status = 'open';

SELECT * FROM open_tickets;

-- MYSQL INDEX

CREATE INDEX  idx_ticket_status
ON tickets(status);

explain
select * from tickets
where status = 'open';

show index from tickets;

-- drop index idx_ticket_status on tickets;

-- MySql TRANSACTIONS
-- start transaction, commit, rollback, savepoint.

START TRANSACTION;

UPDATE Employees
SET department = 'it'
WHERE employee_id = 3;

COMMIT;

-- ROLLBACK
START TRANSACTION;

UPDATE employees
SET department = 'hr'
WHERE employee_id = 3;

ROLLBACK;

-- WINDOW FUNCTION

SELECT employee_id, COUNT(*) AS total_tickets
FROM Tickets 
GROUP BY employee_id;

SELECT 
	ticket_id,
    employee_id,
    issue_title,
    COUNT(*) OVER(
		partition by Employee_id
        ) AS Total_tickets
	FROM Tickets; 
    

-- ROW_NUMBER()

SELECT Ticket_id,
employee_Id,
row_number() over( 
order by created_at desc
) as row_num
from tickets;

-- RANK()

SELECT ticket_id,
priority,
rank() over(
order by 
case 
when priority = 'high' then 1
when priority = 'medium' then 2
when priority = 'low' then 3
else 4
end) as tickets_rank
from tickets;


-- STORE PROCEDURE

DELIMITER //

CREATE PROCEDURE GetOPentickets()
BEGIN 
	select * from tickets
    where status = 'open';
END//

DELIMITER ;

CALL Getopentickets();

-- DROP PROCEDURE getopentickets;


-- UNION

SELECT department,employee_name
FROM employees 
WHERE department = 'IT'

UNION

SELECT department,employee_name
FROM Employees
WHERE department = 'hr';

-- UNION ALL(remove duplicate rows)

SELECT department,employee_name
FROM Employees
WHERE department = "IT"
UNION ALL
SELECT department,Employee_name
FROM employees
WHERE Department = 'HR';




















































