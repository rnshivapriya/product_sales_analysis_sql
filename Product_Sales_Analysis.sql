CREATE TABLE products(
product_id serial PRIMARY KEY,
product_name VARCHAR(10) NOT NULL,
price DECIMAL(10,2)
)

INSERT INTO products(product_name,price)
VALUES ('Apple','2.50'),
('Banana','1.50'),
('Orange','3.00'),
('Mango','2.00')

SELECT * FROM public.products

CREATE TABLE orders (
order_id serial PRIMARY KEY,
product_id INT,
quantity INT,
sales DECIMAL (10,2)
)

INSERT INTO orders (product_id,quantity,sales)
VALUES ('1','10','25.00'),
('1','5','12.50'),
('2','8','12.00'),
('3','12','36.00'),
('4','6','12.00')

SELECT * FROM public.orders

SELECT p.product_name, sum(o.sales) AS total_revenue
FROM public.products p
JOIN orders o ON p.product_id=o.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC







