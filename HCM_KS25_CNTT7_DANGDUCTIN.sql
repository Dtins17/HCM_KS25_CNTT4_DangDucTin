create database company_db;
use company_db;

create table Department (
    dept_id int not null auto_increment,
    dept_name varchar(100) not null,
    location varchar(100),
    primary key (dept_id)
);

create table Employee (
    emp_id int not null auto_increment,
    emp_name varchar(100) not null,
    gender int default 1,
    birth_date date,
    salary decimal(15, 2),
    dept_id int,
    primary key (emp_id),
    constraint fk_employee_dept
        foreign key (dept_id) references Department(dept_id)
        on update cascade
);

create table Project (
    project_id int not null auto_increment,
    project_name varchar(150) not null,
    emp_id int,
    start_date date default (current_date),
    end_date date,
    primary key (project_id),
    constraint fk_project_emp
        foreign key (emp_id) references Employee(emp_id)
);

alter table Employee
    add column email varchar(100) unique;

alter table Project
    modify column project_name varchar(200) not null;

alter table Project
    add constraint chk_project_dates
        check (end_date is null or end_date >= start_date);

insert into Department (dept_id, dept_name, location) values
    (1, 'IT', 'Ha Noi'),
    (2, 'HR', 'HCM'),
    (3, 'Marketing', 'Da Nang');

insert into Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email) values
    (1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
    (2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
    (3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
    (4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

insert into Project (project_id, project_name, emp_id, start_date, end_date) values
    (101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
    (102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
    (103, 'Marketing Campaign', 4, '2024-03-01', null);

set sql_safe_updates = 0;

update Employee
set salary = salary + 200
where dept_id = 1;

update Project
set end_date = '2024-12-31'
where end_date is null;

delete from Project
where start_date < '2024-02-01';

select
    emp_name,
    email,
    case
        when gender = 1 then 'Nam'
        when gender = 0 then 'Nữ'
        else 'Khác'
    end as gender_name
from Employee;

select
    upper(emp_name) as emp_name,
    timestampdiff(year, birth_date, curdate()) as tuổi
from Employee;

select
    e.emp_name,
    e.salary,
    d.dept_name
from Employee e
inner join Department d on e.dept_id = d.dept_id;

select
    emp_id,
    emp_name,
    salary,
    dept_id
from Employee
order by salary desc
limit 2;

select
    d.dept_id,
    d.dept_name,
    count(e.emp_id) as so_luong_nv
from Department d
inner join Employee e on d.dept_id = e.dept_id
group by d.dept_id, d.dept_name
having count(e.emp_id) >= 2;

select
    emp_id,
    emp_name,
    salary
from Employee
where salary > (select avg(salary) from Employee);

select
    emp_id,
    emp_name,
    email,
    salary
from Employee
where emp_id in (
    select distinct emp_id
    from Project
    where emp_id is not null
);

	select
		e.emp_id,
		e.emp_name,
		e.salary,
		e.dept_id
	from Employee e
	where e.salary = (
		select max(e2.salary)
		from Employee e2
		where e2.dept_id = e.dept_id
	);