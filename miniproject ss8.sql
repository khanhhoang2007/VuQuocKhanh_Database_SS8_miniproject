create database miniproject_ss8;
use miniproject_ss8;

create table customer(
    id int auto_increment primary key,
    name varchar(100),
    email varchar(100),
    gender int,
    birth date
);

create table category(
    id int auto_increment primary key,
    name varchar(100)
);

create table product(
    id int auto_increment primary key,
    name varchar(100),
    price double,
    category_id int,
    foreign key (category_id) references category(id)
);

create table orders(
    id int auto_increment primary key,
    customer_id int,
    order_date date,
    foreign key (customer_id) references customer(id)
);

create table order_detail(
    order_id int,
    product_id int,
    quantity int,
    price double,
    primary key(order_id, product_id)
);

insert into customer 
values	(null,'a','a@gmail.com',1,'2002-01-01'),
		(null,'b','b@gmail.com',0,'2001-01-01'),
		(null,'c','c@gmail.com',1,'2003-01-01');

insert into category 
values	(null,'dien tu'),
		(null,'thoi trang');

insert into product 
values (null,'iphone',2000,1),
		(null,'laptop',1500,1),
		(null,'ao',200,2);


insert into orders 
values	(null,1,'2024-01-01'),
		(null,2,'2024-01-02');

insert into order_detail 
values	(1,1,1,2000),
		(1,3,2,200),
		(2,2,1,1500);
        
-- update 
update product set price = 2100 where id = 1;
-- delete
delete from order_detail where order_id = 2;      


select name,
case 
    when gender = 1 then 'nam'
    else 'nu'
end as gioi_tinh
from customer;

select *, year(now()) - year(birth) as tuoi
from customer
order by tuoi
limit 3;

select category_id, count(*) as sl
from product
group by category_id
having count(*) >= 2; 

select *
from product
where price > (select avg(price) from product);

select *
from customer
where id not in (select customer_id from orders);

select *
from product p
where price = (
    select max(price)
    from product
    where category_id = p.category_id
);
