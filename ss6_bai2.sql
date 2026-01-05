create database session6_bai2;
use session6_bai2;
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    city VARCHAR(255)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled'),
    total_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

INSERT INTO customer (customer_id, full_name, city) VALUES
(1, 'Nguyễn Văn A', 'Hà Nội'),
(2, 'Trần Thị B', 'TP.HCM'),
(3, 'Lê Văn C', 'Đà Nẵng'),
(4, 'Phạm Thị D', 'Hải Phòng'),
(5, 'Hoàng Văn E', 'Cần Thơ');

INSERT INTO orders (order_id, customer_id, order_date, status, total_amount) VALUES
(101, 1, '2025-01-01', 'completed', 2500000),
(102, 1, '2025-01-05', 'pending',   1800000),
(103, 2, '2025-01-03', 'completed', 3200000),
(104, 3, '2025-01-04', 'cancelled', 1500000),
(105, 3, '2025-01-10', 'completed', 4200000);

select 
	c.customer_id,
    c.full_name,
    SUM(o.total_amount) as total_spent
from customer c 
join orders o
	on c.customer_id = o.customer_id
group by
	c.customer_id,
	c.full_name;
select 
	c.customer_id,
    c.full_name,
    Max(o.total_amount) as max_order_values
from customer c
join orders o 
	on c.customer_id = o.customer_id
group by 
	c.customer_id,
    c.full_name;
select 
	c.customer_id,
    c.full_name,
    sum(o.total_amount) as total_spent
from customer c
join orders o 
	on c.customer_id = o.customer_id
group by
    c.customer_id,
    c.full_name
order by 
	total_spent DESC;
