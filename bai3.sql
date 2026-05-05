create database hospital_finance;
use hospital_finance;
create table departments (
    department_id int primary key,
    department_name varchar(100) not null
);
create table patients (
    patient_id int primary key,
    department_id int,
    foreign key (department_id) 
        references departments(department_id)
);
create table invoices (
    invoice_id int primary key,
    patient_id int,
    amount decimal(12,2),
    foreign key (patient_id)
        references patients(patient_id)
);
insert into departments values
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'Emergency');
insert into patients values
(101, 1),
(102, 1),
(103, 2),
(104, 3),
(105, 3);
insert into invoices values
(1, 101, 500000),
(2, 101, 300000),
(3, 102, 700000),
(4, 103, 400000),
(5, 104, 1000000),
(6, 105, 600000);
create view department_revenue_view as
select 
    d.department_name,
    count(distinct p.patient_id) as total_patients,
    sum(i.amount) as total_revenue
from departments d
left join patients p 
    on d.department_id = p.department_id
left join invoices i 
    on p.patient_id = i.patient_id
group by d.department_name;
select * from department_revenue_view;