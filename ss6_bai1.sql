create database session6_bai1;
use session6_bai1;
create table customer (
	customer_id int primary key ,
    full_name varchar(225) not null,
    city varchar(255) not null
);
create table orders(
	order_id int primary key,
    customer_id int,
    order_date date not null,
    status ENUM('pending', 'completed', 'cancelled'),
    foreign key (customer_id) references customer(customer_id)
);
insert into customer (customer_id,full_name,city) values 
(1,'Nguyen Van a', 'Sài Gòn'),
(2,'Lê Văn Tình','Thanh Hóa'),
(3,'Trần Đức Trí','Ninh Bình'),
(4, 'Phạm Thị D', 'Hải Phòng'),
(5, 'Hoàng Văn E', 'Cần Thơ');
insert into orders(order_id,customer_id,order_date,status) values
(101, 1, '2025-01-01', 'completed'),
(102, 1, '2025-01-05', 'pending'),
(103, 2, '2025-01-03', 'completed'),
(104, 3, '2025-01-04', 'cancelled'),
(105, 3, '2025-01-10', 'completed');
select 
o.order_id,
o.order_date,
o.status,
c.full_name from orders o join customer c on o.customer_id = c.customer_id;
select 
	c.customer_id,
    c.full_name,
    count(o.order_id) as total_orders
from customer c left join orders o on o.customer_id = c.customer_id group by c.customer_id,c.full_name;
SELECT 
    c.customer_id,
    c.full_name,
    COUNT(o.order_id) AS total_orders
FROM customer c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id,
    c.full_name
HAVING 
    COUNT(o.order_id) >= 1;


