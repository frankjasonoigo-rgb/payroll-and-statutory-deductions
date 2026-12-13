CREATE DATABASE
payroll_management_system;
USE payroll_management_system;

CREATE TABLE departments (
department_id int auto_increment primary key,
department_name varchar(100) not null );

CREATE TABLE employees (
employee_id int auto_increment primary key,
first_name varchar(50) not null,
last_name varchar(50) not null,
email varchar(50) not null,
phone varchar(50),
department_id int,
basic_salary decimal(12,2) not null,
date_employed date,

foreign key (department_id)
references
departments(department_id)
);

create table pay_periods(
period_id int auto_increment primary key,
month int not null,
year int not null,
start_date date,
end_date date,
status varchar(20) default 'open',

unique(month , year)
);

create table payroll(
payroll_id int auto_increment primary key,
employee_id int not null,
period_id int not null,
gross_pay decimal(12,2) not null,
total_deductions decimal(12,2) not null,
net_pay decimal(12,2) not null,

foreign key(employee_id)
references
employees(employee_id),

foreign key(period_id)
references
pay_periods(period_id),

unique(employee_id,period_id)
);

create table deduction_type(
deduction_id int auto_increment primary key,
deduction_name varchar(50) not null,
description varchar(100)
);

create table payroll_deductions (
id int auto_increment primary key,
payroll_id int not null,
deduction_id int not null,
employee_amount decimal(12,2) default 0,
employer_amount decimal(12,2) default 0,

foreign key(payroll_id)
references
payroll(payroll_id),

foreign key(deduction_id)
references
deduction_type(deduction_id)
);

insert into departments
(department_name)
values 
('IT'),
('FINANCE'),
('HUMAN RESOURCE'),
('ADMINISTRATION');




