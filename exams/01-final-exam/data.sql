INSERT INTO customers (customer_id, name)
VALUES
	(1, 'Ирина'),
	(2, 'Павел'),
	(3, 'Анна');

INSERT INTO products (product_id, title)
VALUES 
	(11, 'Мышь'),
	(12, 'Клавиатура'),
	(13, 'Наушники');

INSERT INTO sales (sale_id, customer_id, product_id, quantity, unit_price)
VALUES 
	(101, 1, 11, 2, 1500.00),
	(102, 1, 12, 2, 3000.00),
	(103, 2, 11, 3, 1500.00),
	(104, 2, 12, 2, 3000.00),
	(105, 2, 11, 1, 1500.00);