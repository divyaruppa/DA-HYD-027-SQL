use pratice2;
create table depatment(dept_id int primary key, dept_name varchar(50) unique not null, location varchar(50) not null);
rename table depatment to department;
insert into department(dept_id, dept_name, location) values
(1,'cse','hyd'),
(2,'eee','ap'),
(3,'aiml','chennai'),
(4,'it','hyd');
select *from department;

create table bank_acc(
account_no bigint primary key,
holder_name varchar(50) not null,
balance decimal(10,2) check (balance>=500),
account_type varchar(20) default 'savings',
mobile varchar(15) unique
);

desc bank_acc;

insert into bank_acc(account_no,holder_name,balance,account_type,mobile) values 
(1234,'kavya',3456,default,8985920861),
(2345,'Navya',7800,default,6301532984);

create table college(
id int primary key, name varchar(30) not null, email varchar(30) unique,age int check (age>=18), 
course varchar(30) default 'java');
desc college;

insert into college(id,name,email,age,course) values
(1,'divya','divya@gmail.com',34,default),
(2,'kavya','kavya@gmail.com',23,default);

select *from college;

create table shopping(
id int primary key, amount float check (amount>0), status varchar(10) default 'pending', email varchar(20) unique);

desc shopping;

insert into shopping(id,amount,status,email) values 
(1,345,default,'divya@gmail.com'),
(2,450,'current','kavya@gmail.com');

create table data_base(
sid int primary key auto_increment, sname varchar(20) not null, age int, city varchar(20));

desc data_base;

alter table data_base
add column email varchar(20) unique;

alter table data_base
modify sname varchar(100);

alter table data_base
rename column city to location;

rename table data_base to studentinformation;
desc studentinformation;

alter table studentinformation
drop column email;

create table product(
id int,
name varchar(30),
price float);

desc product;

alter table product 
add column mf_date varchar(30);

alter table product 
rename column name to item;

alter table product
modify price int;

alter table product
drop column mf_date;

drop table product;

create table data_operations(
id int, name varchar(30), duration varchar(20), fee float);

desc course_details;

rename table data_operations to course_details;

create table course_backup like course_details;
desc course_backup;

insert into course_backup select *from course_details;

alter table course_details
drop column id;

truncate table course_backup;
rename table course_details to availcourse;
drop table course_backup;



module 2
create table employees(
emp_id int primary key auto_increment,
emp_name varchar(50),
department varchar(50),
salary decimal(10,2),
experience int, status int);

INSERT INTO employees
(emp_name, department, salary, experience, status)
VALUES
('Ravi',   'IT',        60000, 4, 1),
('Anil',   'HR',        45000, 3, 2),
('Priya',  'Finance',   70000, 6, 4),
('Sneha',  'IT',        85000, 7, 3),
('Kiran',  'Sales',     35000, 2, 1),
('Arjun',  'IT',        55000, 5, 5),
('Divya',  'HR',        40000, 4, 2),
('Rahul',  'Finance',   65000, 8, 6),
('Meena',  'Sales',     30000, 1, 1),
('Suresh', 'IT',        95000, 10, 7),
('Pooja',  'Marketing', 50000, 3, 2),
('Vijay',  'Finance',   48000, 4, 4),
('Neha',   'IT',        72000, 6, 3),
('Amit',   'Sales',     42000, 5, 1),
('Swathi', 'Marketing', 58000, 7, 5);

create table products(
product_id int primary key auto_increment, product_name varchar(50), price decimal(10,2), quantity int);

INSERT INTO products
(product_name, price, quantity)
VALUES
('Laptop',       55000, 10),
('Mouse',         800, 25),
('Keyboard',     1500, 15),
('Monitor',     12000, 8),
('Headphones',   2500, 20),
('Webcam',        3500, 12),
('Printer',      15000, 5),
('SSD',           6000, 18),
('RAM',           4000, 30),
('USB Cable',      500, 40),
('Router',        3000, 10),
('Speaker',       4500, 7);

desc employees;
1
select emp_name,salary,salary+5000 as bonus from employees;
2
select emp_name,salary,salary+(salary*10/100) as increment from employees;
3
select *from employees where salary>50000;
4
select *from employees where salary between 30000 and 60000;
5
select *from employees where department='it' and salary>50000;
6
select *from employees where department in('it','hr');
7
select *from employees where department not in('finance') and experience>3;
8
select *from employees where salary>40000 or experience>3;
9
select salary,salary/100 as division from employees;
10
select price,quantity,price*quantity as total_price from products;
11
update employees 
set salary=salary+(salary*10/100);
12
update employees
set salary=salary+(salary*15/100) where department='it';
13
update products
set price=price-(price*5/100);
14
update products
set quantity=quantity+10
where quantity<20;
17
create table high_salary_employees as select *from employees where salary>60000;
18
create table employees_backup like employees;
insert into employees_backup select *from employees;
19
create table employees_backup1 like employees;
insert into employees_backup1 select *from employees where department='it';
select *from employees_backup1;

CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    job_role VARCHAR(30),
    salary DECIMAL(10,2),
    city VARCHAR(30),
    manager_id INT,
    email VARCHAR(100),
    bonus DECIMAL(10,2)
);
INSERT INTO employee
(emp_id, emp_name, department, job_role, salary, city, manager_id, email, bonus)
VALUES
(101, 'Ravi',   'IT',      'Developer', 65000, 'Hyderabad', 201, 'ravi@gmail.com', 5000),
(102, 'Priya',  'HR',      'Manager',    75000, 'Bangalore', NULL, 'priya@gmail.com', 8000),
(103, 'Arun',   'IT',      'Tester',     45000, 'Chennai',   201, 'arun@gmail.com', NULL),
(104, 'Sneha',  'Finance', 'Analyst',    55000, 'Hyderabad', 202, 'sneha@gmail.com', 4000),
(105, 'Kiran',  'IT',      'Developer', 85000, 'Pune',      201, 'kiran@gmail.com', 10000),
(106, 'Anjali', 'HR',      'Recruiter',  42000, 'Chennai',   202, NULL, 3000),
(107, 'Vijay',  'Finance', 'Accountant', 48000, 'Bangalore', 202, 'vijay@gmail.com', NULL),
(108, 'Meena',  'Sales',   'Executive',  38000, 'Hyderabad', 203, 'meena@gmail.com', 2000),
(109, 'Rahul',  'Sales',   'Manager',    72000, 'Pune',      NULL, 'rahul@gmail.com', 7000),
(110, 'Divya',  'IT',      'Developer',  60000, 'Bangalore', 201, NULL, 5000),
(111, 'Suresh', 'Finance', 'Analyst',    52000, 'Chennai',   202, 'suresh@gmail.com', NULL),
(112, 'Pooja',  'HR',      'Executive',  35000, 'Hyderabad', 102, 'pooja@gmail.com', 1500),
(113, 'Amit',   'IT',      'Support',    40000, 'Pune',      201, 'amit@gmail.com', NULL),
(114, 'Neha',   'Sales',   'Executive',  46000, 'Bangalore', 203, NULL, 2500),
(115, 'Raj',    'IT',      'Architect',  95000, 'Hyderabad', NULL, 'raj@gmail.com', 15000);

#1
select *from employee where salary between 40000 and 60000;

#2
select *from employee where salary not between 50000 and 80000;

#3
select *from employee where department in('it','hr','finance');

#4
select *from employee where department not in('it','hr','sales');

#5
select *from employee where emp_name like 'r%';

#6
select *from employee where emp_name like '%a';

#7
select *from employee where emp_name like '%i%';

#8
select *from employee where emp_name not like 'a%';

#9
select *from employee where email is null;

#10
select *from employee where email is not null;

#11
select *from employee where manager_id is null;

#12
select *from employee where manager_id is not null;

#13
select *from employee where department in('it','hr','finance') and salary between 40000 and 70000;

#14
select *from employee where department not in('it','hr') and salary not between 40000 and 70000;

#15
select *from employee where emp_name like 'r%' or emp_name like 's%' and salary>40000;

#16
select *from employee where department in('it','finance','sales') and bonus is not null;

#17
update employee
set salary=salary+(salary*10/100)
where department='it' and salary<60000;

select *from employee;

#18
update employee
set bonus=5000
where bonus is null and salary>45000;

#19
delete from employee 
where department='sales'and salary<45000;

#20
select *from employee where salary between 45000 and 90000 and department in ('it','finance','sales') and emp_name like '%a%' and email is not null and bonus is not null;