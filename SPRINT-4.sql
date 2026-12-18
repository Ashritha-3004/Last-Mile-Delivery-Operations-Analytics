--SPRINT-4
--4.1-Understanding the Delivery Demand

--1: Which delivery zones generate the highest number of orders?
select delivery_zone_id,count(order_id) as total_orders from orders
group by delivery_zone_id
order by total_orders desc;

--2: Which service type has the highest order volume?
select service_type,count(order_id) as total_orders from orders
group by service_type
order by total_orders desc;

--3:How are orders distributed across different priority levels?
select priority,count(order_id) as total_orders from orders
group by priority
order by total_orders desc;   


--4:How does order volume change month by month?
select extract(year from order_date) as year ,extract(month from order_date) as month,count(order_id) as total_orders from orders
group by year,month
order by year,month;

--5:Which delivery zones generate the highest total order value?
select delivery_zone_id,sum(total_value) as total_order_value from orders
group by delivery_zone_id
order by total_order_value desc;

--4.2-Understanding the Customer Order Behaviour

--1. Which customers have placed the highest number of orders?
select c.customer_id,c.customer_name,count(o.order_id) as total_orders 
from customers c
join orders o
on c.customer_id=o.customer_id
group by c.customer_id,c.customer_name
order by total_orders desc;

--2.Which customers generate the highest total order value?
select c.customer_id,c.customer_name,sum(o.total_value) as total_order_value 
from customers c
join orders o
on c.customer_id=o.customer_id
group by c.customer_id,c.customer_name
order by total_order_value desc;

--3.How does customer order activity vary across different delivery zones?
select delivery_zone_id , count(order_id) as total_orders,count(distinct customer_id) as total_customers
from orders
group by delivery_zone_id
order by total_orders desc;

--4.How does ordering behaviour differ between business and individual customers?
select c.customer_type,count(o.order_id) as total_orders,sum(o.total_value) as total_value 
from customers c
join orders o
on c.customer_id=o.customer_id
group by c.customer_type;

--5.How does customer ordering activity change over time?
select extract(year from order_date) as order_year,
extract(month from order_date) as order_month,
count(distinct customer_id) as active_customers,
count(order_id) as total_orders
from orders
group by order_year,order_month
order by order_year,order_month ;


--4.3-Evaluate Delivery Performance
--1.How do delivery outcomes vary across different delivery zones?
select o.delivery_zone_id,d.status,count(d.delivery_id ) as total_deliveries
from orders o
join deliveries d
on o.order_id=d.order_id
group by d.status,o.delivery_zone_id
order by total_deliveries desc;

--2.What is the average delivery duration across deliveries?
select status,avg(delivery_duration_min) as avg_delivery_duration from deliveries
group by status
order by avg_delivery_duration desc;

--3.How are deliveries distributed across different delivery statuses?
select status,count(delivery_id) as num_of_deliveries
from deliveries
group by status
order by num_of_deliveries desc;

--4.Which delivery zones have higher delivery activity and poorer delivery outcomes?
select o.delivery_zone_id,count (d.delivery_id)as total_deliveries,
count(case when d.status = 'Failed' then 1 end) as failed_deliveries
from orders o
join deliveries d
on o.order_id=d.order_id
group by o.delivery_zone_id
order by failed_deliveries desc;

--5.How does delivery performance change over time?
select extract(year from assigned_date) as order_year,
extract(month from assigned_date) as order_month,
count(delivery_id) as num_of_deliveries,
count(case when status='Failed' then 1 end) as failed_deliveries
from deliveries
group by order_year,order_month
order by order_year,order_month ;

--4.4 Understand Driver and Vehicle Performance
--1.Which drivers handle the highest number of deliveries?
select dr.driver_id,dr.driver_name,count(de.delivery_id) as total_deliveries
from drivers dr
join deliveries de
on dr.driver_id=de.driver_id
group by dr.driver_id,dr.driver_name
order by total_deliveries desc;

--2.How do delivery outcomes vary across different drivers?
select dr.driver_name,de.status,count(de.delivery_id) as total_deliveries
from drivers dr
join deliveries de
on dr.driver_id=de.driver_id
group by dr.driver_id,dr.driver_name,de.status
order by total_deliveries desc;

--3.What is the average delivery duration for each driver?
select dr.driver_name,avg(de.delivery_duration_min) as avg_delivery_duration
from drivers dr
join deliveries de
on dr.driver_id=de.driver_id
group by dr.driver_id,dr.driver_name
order by avg_delivery_duration desc;

--4.How are vehicles utilized across different vehicle types?
select v.vehicle_id,v.vehicle_type,count(d.delivery_id) as total_deliveries
from vehicles v
join deliveries d
on v.vehicle_id=d.vehicle_id
group by v.vehicle_id,v.vehicle_type
order by total_deliveries desc;

--5.How does delivery performance vary across different vehicles?
select v.vehicle_id,v.vehicle_type,d.status,count(d.delivery_id) as total_deliveries
from vehicles v
join deliveries d
on v.vehicle_id=d.vehicle_id
group by d.status,v.vehicle_id,v.vehicle_type
order by total_deliveries desc;

--4.5 - Identify Delivery Problems
--1.Which deliveries required multiple attempts before completion?
select delivery_id,order_id,delivery_attempt,status 
from deliveries
where delivery_attempt>1
order by delivery_attempt desc;

--2.What are the most common delivery statuses and problem patterns?
select status,count(delivery_id) as total_deliveries
from deliveries
group by status
order by total_deliveries desc;

--3.How does delivery performance differ between single-attempt and multiple-attempt deliveries?
select
    case
        when delivery_attempt = 1 then 'single attempt'
        else 'multiple attempts'
    end as attempt_type,
    count(delivery_id) as total_deliveries,
    avg(delivery_duration_min) as avg_delivery_duration,
    count(case when status = 'Failed' then 1 end) as failed_deliveries
from deliveries
group by attempt_type;

--4.Which delivery zones experience the highest number of delivery problems?
select o.delivery_zone_id,count(d.delivery_id) as total_deliveries,
count(case when d.status = 'Failed' then 1 end) as failed_deliveries,
count(case when d.delivery_attempt > 1 then 1 end) as multiple_attempt_deliveries
from orders o
join deliveries d
on o.order_id=d.order_id
group by o.delivery_zone_id
order by failed_deliveries desc;