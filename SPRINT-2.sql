--Sprint 2
create database quickroute_db;

--creating tables
--customers
create table customers( customer_id varchar(20) primary key,
                        customer_name varchar(100) not null,
						city varchar(50 ),
						delivery_zone_id varchar(10) ,
						preferred_time_slot varchar(30),
						customer_type varchar(20) ,
						account_since date);  
select * from customers;

--orders
create table orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    order_date DATE,
    delivery_zone_id VARCHAR(10),
    package_weight_kg DECIMAL(5,2),
    service_type VARCHAR(20),
    priority VARCHAR(10),
    total_value DECIMAL(10,2),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

select * from orders;

--drivers
create table drivers(driver_id varchar(10) primary key,
                     driver_name varchar(100) not null,
					 hire_date date,
					 rating decimal(3,2) check(rating between 0 and 5),
					 employment_type varchar(20),
					 is_active varchar(3));

select * from drivers;

--vehicles
create table vehicles( vehicle_id varchar(10) primary key,
                          vehicle_type varchar(20),
						  fuel_type varchar(20),
						  max_payload_kg decimal(7,2),
						  depot varchar(10),
						  last_Service_date date,
						  is_active varchar(3));
select * from vehicles;

--deliveries
create table deliveries(delivery_id varchar(20) primary key,
                        order_id varchar(20) not null,
						driver_id varchar(10) not null,
						vehicle_id varchar(10) not null,
						assigned_date date,
						actual_delivery_date date,
						status varchar(20),
						delivery_attempt smallint,
						distance_km decimal(6,2),
						delivery_duration_min int,
						
						foreign key (order_id)
						references orders(order_id),
						
						foreign key (driver_id)
						references drivers(driver_id),
						
						foreign key (vehicle_id)
						references vehicles(vehicle_id));
select * from deliveries;
