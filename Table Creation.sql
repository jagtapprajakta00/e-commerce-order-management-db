---Table creation

--Users Table
CREATE TABLE users(
user_id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
password VARCHAR(100) NOT NULL,
phone VARCHAR(15),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--Categories Table

CREATE TABLE categories(
category_id SERIAL PRIMARY KEY,
category_name VARCHAR(100) NOT NULL
);

--Products Table

CREATE TABLE products(
product_id SERIAL PRIMARY KEY,
product_name VARCHAR(100) NOT NULL,
category_id INT,
price DECIMAL(10,2) CHECK(price > 0),
stock INT CHECK(stock >=0),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

FOREIGN KEY (category_id)
REFERENCES categories(category_id)
);

--Orders Table

CREATE TABLE orders(
order_id SERIAL PRIMARY KEY,
user_id INT,
order_date DATE DEFAULT CURRENT_DATE,
total_amount DECIMAL(10,2),

FOREIGN KEY (user_id)
REFERENCES users(user_id)
);

--Order items table

CREATE TABLE order_items (
order_item_id SERIAL PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT CHECK (quantity > 0),
price DECIMAL(10,2),

FOREIGN KEY (order_id)
REFERENCES orders(order_id),

FOREIGN KEY (product_id)
REFERENCES products(product_id)
);

--Payments table

CREATE TABLE payments (
payment_id SERIAL PRIMARY KEY,
order_id INT,
payment_method VARCHAR(50),
payment_status VARCHAR(20),
payment_date DATE DEFAULT CURRENT_DATE,

FOREIGN KEY (order_id)
REFERENCES orders(order_id)
);


