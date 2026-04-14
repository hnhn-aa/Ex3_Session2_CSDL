create database session2_csdl;

use session2_csdl;

create table customers (
	customer_id int auto_increment,
    customer_name varchar(100) not null,
    email varchar (100) unique,
    primary key (customer_id)
);

create table orders(
	order_id int auto_increment,
    order_date date default (current_date()),
    total_price decimal(10,2) not null default 0 check(total_price >=0),
    customer_id int not null,
    primary key (order_id),
    foreign key (customer_id) references customers(customer_id)
);