CREATE TABLE customers(
	customer_id integer NOT NULL PRIMARY KEY,
	name text NOT NULL
);

CREATE TABLE products(
	product_id integer NOT NULL PRIMARY KEY,
	title text NOT NULL
);

CREATE TABLE sales(
	sale_id integer NOT NULL PRIMARY KEY,
	customer_id integer NOT NULL REFERENCES customers(customer_id),
	product_id integer NOT NULL REFERENCES products(product_id),
	quantity integer NOT NULL CHECK (quantity > 0),
	unit_price numeric(10, 2) NOT NULL CHECK (unit_price >= 0)
);