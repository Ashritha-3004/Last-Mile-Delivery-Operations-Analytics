--SPRINT-3
--1.What is the total number of customers?
select count(*) as total_customers from customers;

--2.What is the total number of orders?
select count(*) as total_orders from orders;

--3.What is the total number of deliveries?
select count(*)as total_deliveries from deliveries;

--4.What are the different service types available?
select distinct(Service_type) from orders;

--5.How many drivers are currently active?
select count(*) from drivers
where is_active='Yes';

--6.What are the different vehicle types?
select distinct(vehicle_type) from vehicles;

--7.What is the total order value?
select sum(total_value)as total_order_value from orders;

--8.What is the average package weight?
select round(avg(package_weight_kg),2) as avg_package_weight from orders;
