create database ecommerce_company;
use ecommerce_company;
create table customers(customer_id int primary key auto_increment,customer_name varchar(50) not null,
email varchar(50) unique,city varchar(50),registration_date date);
select*from customers;
create table products(product_id int primary key auto_increment,product_name varchar(50)not null,category varchar(50)not null,
price decimal(10,2)not null,stock_quantity int not null,check(price>0),check(stock_quantity>=0));
select*from products;
create table orders (order_id int primary key auto_increment,customer_id int not null,
order_date date not null,order_status varchar(50) not null,total_amount decimal(10,2) not null,
foreign key (customer_id) references customers(customer_id),check (total_amount >= 0));
create table payments (payment_id int primary key auto_increment,order_id int not null,payment_date date not null,
payment_mode varchar(50) not null,payment_status varchar(50) not null,foreign key (order_id)references orders(order_id));
select*from payments;
create table delivery (delivery_id int primary key auto_increment,order_id int not null,delivery_date date not null,
delivery_status varchar(50) not null,foreign key (order_id)references orders(order_id));
select*from delivery;
create table order_items (item_id int primary key auto_increment,order_id int not null,product_id int not null,quantity int not null,
unit_price decimal(10,2) not null,foreign key (order_id)references orders(order_id),foreign key (product_id)references products(product_id),
check (quantity > 0),check (unit_price > 0));
select*from order_items;
show tables;
#task2---->DATA INSERTION
INSERT INTO Customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(1, 'Arun Kumar', 'arun@gmail.com', 'Chennai', '2025-01-10'),
(2, 'Priya Sharma', 'priya@gmail.com', 'Bangalore', '2025-01-15'),
(3, 'Rahul Raj', 'rahul@gmail.com', 'Coimbatore', '2025-02-01'),
(4, 'Divya Lakshmi', 'divya@gmail.com', 'Chennai', '2025-02-12'),
(5, 'Karthik S', 'karthik@gmail.com', 'Madurai', '2025-02-20'),
(6, 'Sneha R', 'sneha@gmail.com', 'Salem', '2025-03-05'),
(7, 'Vignesh Kumar', 'vignesh@gmail.com', 'Trichy', '2025-03-10'),
(8, 'Nithya Devi', 'nithya@gmail.com', 'Chennai', '2025-03-15'),
(9, 'Santhosh M', 'santhosh@gmail.com', 'Erode', '2025-04-01'),
(10, 'Meena K', 'meena@gmail.com', 'Tiruppur', '2025-04-08'),
(11, 'Harish Kumar', 'harish@gmail.com', 'Chennai', '2025-04-12'),
(12, 'Keerthana R', 'keerthana@gmail.com', 'Bangalore', '2025-04-15'),
(13, 'Madhan S', 'madhan@gmail.com', 'Madurai', '2025-04-20'),
(14, 'Anitha Devi', 'anitha@gmail.com', 'Salem', '2025-05-02'),
(15, 'Praveen Raj', 'praveen@gmail.com', 'Trichy', '2025-05-08'),
(16, 'Swetha M', 'swetha@gmail.com', 'Chennai', '2025-05-12'),
(17, 'Dinesh Kumar', 'dinesh@gmail.com', 'Erode', '2025-05-18'),
(18, 'Kavya S', 'kavya@gmail.com', 'Coimbatore', '2025-05-22'),
(19, 'Naveen R', 'naveen@gmail.com', 'Tiruppur', '2025-06-01'),
(20, 'Aishwarya K', 'aishwarya@gmail.com', 'Vellore', '2025-06-05'),
(21, 'Sanjay Kumar', 'sanjay@gmail.com', 'Chennai', '2025-06-10'),
(22, 'Pavithra S', 'pavithra@gmail.com', 'Madurai', '2025-06-15'),
(23, 'Aravind R', 'aravind@gmail.com', 'Salem', '2025-06-20'),
(24, 'Deepika M', 'deepika@gmail.com', 'Trichy', '2025-06-25'),
(25, 'Lokesh K', 'lokesh@gmail.com', 'Erode', '2025-07-01'),
(26, 'Ramya Devi', 'ramya@gmail.com', 'Chennai', '2025-07-05'),
(27, 'Surya Prakash', 'surya@gmail.com', 'Coimbatore', '2025-07-10'),
(28, 'Janani R', 'janani@gmail.com', 'Bangalore', '2025-07-15'),
(29, 'Gokul S', 'gokul@gmail.com', 'Tiruppur', '2025-07-20'),
(30, 'Nandhini K', 'nandhini@gmail.com', 'Vellore', '2025-07-25'),
(31, 'Ashwin Kumar', 'ashwin@gmail.com', 'Chennai', '2025-08-01'),
(32, 'Monisha R', 'monisha@gmail.com', 'Madurai', '2025-08-05'),
(33, 'Bharath S', 'bharath@gmail.com', 'Salem', '2025-08-10'),
(34, 'Sowmya Devi', 'sowmya@gmail.com', 'Trichy', '2025-08-15'),
(35, 'Vijay Kumar', 'vijay@gmail.com', 'Erode', '2025-08-20'),
(36, 'Harini M', 'harini@gmail.com', 'Chennai', '2025-08-25'),
(37, 'Manoj R', 'manoj@gmail.com', 'Coimbatore', '2025-09-01'),
(38, 'Divya S', 'divya2@gmail.com', 'Bangalore', '2025-09-05'),
(39, 'Ramesh K', 'ramesh@gmail.com', 'Tiruppur', '2025-09-10'),
(40, 'Shalini R', 'shalini@gmail.com', 'Vellore', '2025-09-15'),
(41, 'Ajay Kumar', 'ajay@gmail.com', 'Chennai', '2025-09-20'),
(42, 'Mahalakshmi R', 'maha@gmail.com', 'Madurai', '2025-09-25'),
(43, 'Suresh B', 'suresh@gmail.com', 'Salem', '2025-10-01'),
(44, 'Gayathri S', 'gayathri@gmail.com', 'Trichy', '2025-10-05'),
(45, 'Prakash M', 'prakash@gmail.com', 'Erode', '2025-10-10'),
(46, 'Abinaya K', 'abinaya@gmail.com', 'Chennai', '2025-10-15'),
(47, 'Ranjith R', 'ranjith@gmail.com', 'Coimbatore', '2025-10-20'),
(48, 'Sangeetha M', 'sangeetha@gmail.com', 'Bangalore', '2025-10-25'),
(49, 'Kishore S', 'kishore@gmail.com', 'Tiruppur', '2025-11-01'),
(50, 'Tharani V', 'tharani@gmail.com', 'Vellore', '2025-11-05');
select*from customers;
select count(*)from customers;
 insert into Products(product_id, product_name, category, price, stock_quantity)values
(1, 'Samsung Galaxy M15', 'Electronics', 14999, 25),
(2, 'Apple iPhone 15', 'Electronics', 59999, 15),
(3, 'HP Pavilion Laptop', 'Electronics', 58999, 10),
(4, 'Dell Wireless Mouse', 'Accessories', 799, 50),
(5, 'Logitech Keyboard', 'Accessories', 1299, 40),
(6, 'Boat Rockerz Headphones', 'Electronics', 1999, 35),
(7, 'Sony Bluetooth Speaker', 'Electronics', 3499, 20),
(8, 'Nike Running Shoes', 'Footwear', 2999, 30),
(9, 'Adidas Sports Shoes', 'Footwear', 3499, 25),
(10, 'Puma Casual Shoes', 'Footwear', 2499, 20),
(11, 'Levis Denim Jeans', 'Clothing', 1999, 45),
(12, 'Allen Solly Formal Shirt', 'Clothing', 1599, 30),
(13, 'Peter England T-Shirt', 'Clothing', 899, 50),
(14, 'Roadster Jacket', 'Clothing', 2799, 18),
(15, 'Wildcraft Backpack', 'Accessories', 1499, 35),
(16, 'American Tourister Bag', 'Accessories', 2299, 20),
(17, 'Prestige Pressure Cooker', 'Home Appliances', 2499, 15),
(18, 'Butterfly Mixer Grinder', 'Home Appliances', 3299, 12),
(19, 'Philips Electric Iron', 'Home Appliances', 1199, 25),
(20, 'Havells LED Bulb', 'Home Appliances', 199, 100),
(21, 'Milton Water Bottle', 'Home & Kitchen', 499, 60),
(22, 'Cello Lunch Box', 'Home & Kitchen', 399, 55),
(23, 'Pigeon Gas Stove', 'Home Appliances', 2899, 10),
(24, 'Classmate Notebook Set', 'Stationery', 299, 80),
(25, 'Parker Ball Pen', 'Stationery', 150, 100),
(26, 'Wild Stone Perfume', 'Personal Care', 599, 40),
(27, 'Mamaearth Face Wash', 'Personal Care', 249, 50),
(28, 'Lakme Sunscreen', 'Personal Care', 399, 45),
(29, 'Fastrack Wrist Watch', 'Accessories', 1999, 22),
(30, 'Casio Digital Watch', 'Accessories', 2499, 18);
select*from products;
INSERT INTO Orders(order_id, customer_id, order_date, order_status, total_amount)VALUES
(1, 1, '2025-06-01', 'Delivered', 2499),
(2, 2, '2025-06-02', 'Pending', 59999),
(3, 3, '2025-06-03', 'Shipped', 3499),
(4, 4, '2025-06-04', 'Delivered', 1999),
(5, 5, '2025-06-05', 'Processing', 1299),
(6, 6, '2025-06-06', 'Delivered', 14999),
(7, 7, '2025-06-07', 'Pending', 799),
(8, 8, '2025-06-08', 'Shipped', 3299),
(9, 9, '2025-06-09', 'Delivered', 899),
(10, 10, '2025-06-10', 'Processing', 2299),
(11, 11, '2025-06-11', 'Delivered', 1999),
(12, 12, '2025-06-12', 'Pending', 249),
(13, 13, '2025-06-13', 'Shipped', 58999),
(14, 14, '2025-06-14', 'Delivered', 499),
(15, 15, '2025-06-15', 'Processing', 2799),
(16, 16, '2025-06-16', 'Delivered', 3499),
(17, 17, '2025-06-17', 'Pending', 1199),
(18, 18, '2025-06-18', 'Shipped', 1999),
(19, 19, '2025-06-19', 'Delivered', 399),
(20, 20, '2025-06-20', 'Processing', 2499),
(21, 21, '2025-06-21', 'Delivered', 1599),
(22, 22, '2025-06-22', 'Pending', 299),
(23, 23, '2025-06-23', 'Shipped', 3299),
(24, 24, '2025-06-24', 'Delivered', 150),
(25, 25, '2025-06-25', 'Processing', 1999),
(26, 26, '2025-06-26', 'Delivered', 15798),
(27, 27, '2025-06-27', 'Pending', 61298),
(28, 28, '2025-06-28', 'Shipped', 5498),
(29, 29, '2025-06-29', 'Delivered', 3898),
(30, 30, '2025-06-30', 'Processing', 2998),
(31, 31, '2025-07-01', 'Delivered', 16498),
(32, 32, '2025-07-02', 'Pending', 2798),
(33, 33, '2025-07-03', 'Shipped', 4798),
(34, 34, '2025-07-04', 'Delivered', 2798),
(35, 35, '2025-07-05', 'Processing', 3798),
(36, 36, '2025-07-06', 'Delivered', 4498),
(37, 37, '2025-07-07', 'Pending', 3798),
(38, 38, '2025-07-08', 'Shipped', 2498),
(39, 39, '2025-07-09', 'Delivered', 4798),
(40, 40, '2025-07-10', 'Processing', 4998),
(41, 41, '2025-07-11', 'Delivered', 2998),
(42, 42, '2025-07-12', 'Pending', 3798),
(43, 43, '2025-07-13', 'Shipped', 3998),
(44, 44, '2025-07-14', 'Delivered', 4798),
(45, 45, '2025-07-15', 'Processing', 2898),
(46, 46, '2025-07-16', 'Delivered', 5498),
(47, 47, '2025-07-17', 'Pending', 2798),
(48, 48, '2025-07-18', 'Shipped', 3898),
(49, 49, '2025-07-19', 'Delivered', 3498),
(50, 50, '2025-07-20', 'Processing', 4998),
(51, 1, '2026-06-01', 'Delivered', 2850.00),
(52, 2, '2026-06-03', 'Pending', 1750.00),
(53, 3, '2026-06-05', 'Shipped', 4200.00),
(54, 4, '2026-06-07', 'Delivered', 3600.00),
(55, 5, '2026-06-09', 'Cancelled', 1950.00),
(56, 6, '2026-06-11', 'Delivered', 5400.00),
(57, 7, '2026-06-13', 'Pending', 2300.00),
(58, 8, '2026-06-15', 'Shipped', 3150.00),
(59, 9, '2026-06-17', 'Delivered', 6800.00),
(60, 10, '2026-06-19', 'Pending', 1450.00),
(61, 11, '2026-07-01', 'Delivered', 4750.00),
(62, 12, '2026-07-03', 'Shipped', 2600.00),
(63, 13, '2026-07-05', 'Pending', 3850.00),
(64, 14, '2026-07-07', 'Delivered', 7200.00),
(65, 15, '2026-07-09', 'Cancelled', 2100.00),
(66, 16, '2026-07-11', 'Delivered', 5900.00),
(67, 17, '2026-07-13', 'Pending', 1650.00),
(68, 18, '2026-07-15', 'Shipped', 4400.00),
(69, 19, '2026-07-17', 'Delivered', 8250.00),
(70, 20, '2026-07-19', 'Pending', 2950.00),
(71, 21, '2026-08-01', 'Shipped', 3500.00),
(72, 22, '2026-08-03', 'Delivered', 6100.00),
(73, 23, '2026-08-05', 'Pending', 1850.00),
(74, 24, '2026-08-07', 'Delivered', 9300.00),
(75, 25, '2026-08-09', 'Cancelled', 2750.00),
(76, 26, '2026-08-11', 'Shipped', 4950.00),
(77, 27, '2026-08-13', 'Delivered', 3800.00),
(78, 28, '2026-08-15', 'Pending', 2250.00),
(79, 29, '2026-08-17', 'Delivered', 7600.00),
(80, 30, '2026-08-19', 'Shipped', 3150.00),
(81, 31, '2026-09-01', 'Delivered', 5200.00),
(82, 32, '2026-09-03', 'Pending', 1900.00),
(83, 33, '2026-09-05', 'Shipped', 4650.00),
(84, 34, '2026-09-07', 'Delivered', 8700.00),
(85, 35, '2026-09-09', 'Cancelled', 2400.00),
(86, 36, '2026-09-11', 'Delivered', 6350.00),
(87, 37, '2026-09-13', 'Pending', 2850.00),
(88, 38, '2026-09-15', 'Shipped', 4100.00),
(89, 39, '2026-09-17', 'Delivered', 7950.00),
(90, 40, '2026-09-19', 'Pending', 1550.00),
(91, 41, '2026-10-01', 'Delivered', 5800.00),
(92, 42, '2026-10-03', 'Shipped', 3250.00),
(93, 43, '2026-10-05', 'Pending', 2150.00),
(94, 44, '2026-10-07', 'Delivered', 9400.00),
(95, 45, '2026-10-09', 'Cancelled', 1800.00),
(96, 46, '2026-10-11', 'Delivered', 6750.00),
(97, 47, '2026-10-13', 'Pending', 2900.00),
(98, 48, '2026-10-15', 'Shipped', 5350.00),
(99, 49, '2026-10-17', 'Delivered', 8100.00),
(100, 50, '2026-10-19', 'Pending', 2450.00);
select*from orders;
select*from products;
desc order_items;
insert into order_items(order_id, product_id, quantity, unit_price)values
(1, 1, 2, 450.00),
(1, 2, 1, 650.00),
(1, 3, 2, 350.00),
(1, 4, 1, 800.00),
(1, 5, 2, 250.00),
(2, 6, 1, 550.00),
(2, 7, 2, 400.00),
(2, 8, 1, 900.00),
(2, 9, 2, 300.00),
(2, 10, 1, 750.00),
(3, 11, 2, 450.00),
(3, 12, 1, 600.00),
(3, 13, 3, 500.00),
(3, 14, 1, 850.00),
(3, 15, 2, 350.00);
select*from order_items;
insert into payments(order_id, payment_date, payment_mode, payment_status)values
(1, '2026-12-01', 'UPI', 'Completed'),
(2, '2026-12-02', 'Card', 'Completed'),
(3, '2026-12-03', 'Cash', 'Pending'),
(4, '2026-12-04', 'UPI', 'Completed'),
(5, '2026-12-05', 'Card', 'Failed');
insert into delivery(order_id, delivery_date, delivery_status)values
(1, '2026-12-03', 'Delivered'),
(2, '2026-12-04', 'Shipped'),
(3, '2026-12-05', 'Pending'),
(4, '2026-12-06', 'Out for Delivery'),
(5, '2026-12-07', 'Delivered');
insert into customers(customer_name, email, city, registration_date)values('Test Customer', null, 'Chennai', '2026-12-07');

insert into customers(customer_name, email, city, registration_date)select'Duplicate Test',email,'Chennai','2026-12-07'
from customers where customer_id = 1;

start transaction;
insert into products(product_name, category, price, stock_quantity)values('Invalid Test Product', 'Electronics', 500, -5);
Rollback;
#task 3
select email, COUNT(*) from customers where email is not null group by email having count(*)>1;
select o.* from orders o left join customers c on o.customer_id = c.customer_id where c.customer_id is null;
select*from products where stock_quantity < 0;
select o.order_id,o.total_amount,sum(oi.quantity * oi.unit_price) as calculated_amount
from orders o join order_items oi on o.order_id = oi.order_id group by o.order_id,
 o.total_amount having o.total_amount <> sum(oi.quantity * oi.unit_price);
 select*from customers where email is null;
 select c.customer_id,c.customer_name,sum(o.total_amount) as total_purchase from customers c
left join orders o on c.customer_id = o.customer_id group by c.customer_id, c.customer_name;
select c.customer_id,c.customer_name,sum(o.total_amount) as total_purchase,
case when sum(o.total_amount) >= 10000 then 'high'
when sum(o.total_amount) >= 5000 then 'medium'
else 'low'end as customer_category
from customers c
left join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name;
select year(order_date) as sales_year,month(order_date) as sales_month,sum(total_amount) as monthly_sales from orders
group by year(order_date), month(order_date)
order by sales_year, sales_month;
select p.product_id,p.product_name,sum(oi.quantity) as total_sold from products p
join order_items oi
on p.product_id = oi.product_id
group by p.product_id, p.product_name
order by total_sold desc
limit 5;
select p.product_id,p.product_name,sum(oi.quantity * oi.unit_price) as product_revenue
from products p
join order_items oi
on p.product_id = oi.product_id
group by p.product_id, p.product_name;
select c.customer_id,c.customer_name from customers c
left join orders o
on c.customer_id = o.customer_id
where o.order_id is null;
select c.customer_id,c.customer_name,count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having count(o.order_id)>3;
#task 5
with customer_summary as (select customer_id,count(order_id) as total_orders,
sum(total_amount) as total_purchase from orders
group by customer_id)
select c.customer_id,c.customer_name,
coalesce(cs.total_orders, 0) as total_orders,
coalesce(cs.total_purchase, 0) as total_purchase from customers c
left join customer_summary cs
on c.customer_id = cs.customer_id
order by total_purchase desc;

with recursive date_sequence as (select date('2026-01-01') as order_date union all
select date_add(order_date, interval 1 day)
from date_sequence
where order_date < '2026-01-10')
select * from date_sequence;

select p.product_id,p.product_name,
sum(oi.quantity * oi.unit_price) as total_revenue,rank() over (order by sum(oi.quantity * oi.unit_price) desc) as revenue_rank
from products p
join order_items oi
on p.product_id = oi.product_id
group by p.product_id, p.product_name
order by revenue_rank;

select order_id,customer_id,total_amount,
case
when total_amount >= 10000 then 'High Value'
when total_amount >= 5000 then 'Medium Value'
else 'Low Value'
end as order_category from orders;

delimiter //
create procedure insert_order(in p_customer_id int,in p_order_date date,in p_status varchar(50),in p_total_amount decimal(10,2))
begin
insert into orders
(customer_id, order_date, order_status, total_amount)values
(p_customer_id, p_order_date, p_status, p_total_amount);
end //
delimiter ;
call insert_order(1, '2026-12-08', 'Pending', 2500.00);
select*from orders
order by order_id desc;
delimiter //

create procedure update_order(in p_order_id int,in p_status varchar(50))
begin
update orders
set status = p_status
where order_id = p_order_id;
end //
delimiter ;
call update_order(1, 'Delivered');
desc orders;xrong

delimiter //

create trigger update_product_stock
after insert on order_items
for each row
begin
    update products
    set stock_quantity = stock_quantity - new.quantity
    where product_id = new.product_id;
end //

delimiter ;

start transaction;

insert into orders
(customer_id, order_date, order_status, total_amount)
values
(1, '2026-12-08', 'Pending', 2500.00);

insert into payments
(order_id, payment_date, payment_amount, payment_status)
values
(last_insert_id(), '2026-12-08', 2500.00, 'Completed');

commit;

create index idx_orders_customer
on orders(customer_id);
show index from orders;

#task6
select
    o.order_id,
    o.customer_id,
    o.total_amount,
    p.payment_status
from orders o
join payments p
on o.order_id = p.order_id
where p.payment_status = 'Failed';

select
    o.order_id,
    o.customer_id,
    o.order_status,
    p.payment_status,
    p.payment_amount
from orders o
join payments p
on o.order_id = p.order_id
where o.order_status = 'Cancelled';xrong

select
    o.order_id,
    o.total_amount,
    sum(oi.quantity * oi.unit_price) as calculated_total
from orders o
join order_items oi
on o.order_id = oi.order_id
group by o.order_id, o.total_amount
having o.total_amount <> sum(oi.quantity * oi.unit_price);

select
    email,
    count(*) as duplicate_count
from customers
group by email
having count(*) > 1;

select
    order_id,
    customer_id,
    order_date,
    order_status
from orders
where order_status = 'Pending'
and order_date < date_sub(curdate(), interval 5 day);

select
    o.order_id,
    o.customer_id,
    o.order_date,
    o.total_amount
from orders o
left join order_items oi
on o.order_id = oi.order_id
where oi.order_id is null;

select
    o.order_id,
    o.customer_id,
    o.total_amount,
    o.order_status
from orders o
left join payments p
on o.order_id = p.order_id
where p.order_id is null;



