-- Data insertion

--data insertion users table

INSERT INTO users(name,email,password,phone)
VALUES
('Amit Sharma','amit@gmail.com','12345','9876543210'),
('Priya Singh','priya@gmail.com','12345','9876543211'),
('Rahul Patil','rahul@gmail.com','12345','9876543212'),
('Sneha Kulkarni','sneha@gmail.com','12345','9876543213'),
('Rohit Verma','rohit@gmail.com','12345','9876543214'),
('Anjali Mehta','anjali@gmail.com','12345','9876543215'),
('Vikas Gupta','vikas@gmail.com','12345','9876543216'),
('Pooja Desai','pooja@gmail.com','12345','9876543217'),
('Arjun Nair','arjun@gmail.com','12345','9876543218'),
('Neha Kapoor','neha@gmail.com','12345','9876543219');

--data insertion categories table

INSERT INTO categories(category_name)
VALUES
('Electronics'),
('Clothing'),
('Books'),
('Home Appliances'),
('Beauty'),
('Sports'),
('Toys'),
('Furniture'),
('Groceries'),
('Stationery');

--data insertion into products

INSERT INTO products(product_name,category_id,price,stock)
VALUES
('Laptop',1,60000,10),
('Mobile Phone',1,30000,15),
('Headphones',1,2000,40),
('T-Shirt',2,800,50),
('Jeans',2,1500,30),
('Novel Book',3,500,40),
('Microwave Oven',4,7000,12),
('Face Cream',5,350,60),
('Football',6,900,25),
('Office Chair',8,4500,20);

--data insertion into orders

INSERT INTO orders(user_id,total_amount)
VALUES
(1,60800),
(2,30800),
(3,1500),
(4,7000),
(5,350),
(6,4500),
(7,2000),
(8,900),
(9,800),
(10,60000);

--data insertion into order items

INSERT INTO order_items(order_id,product_id,quantity,price)
VALUES
(1,1,1,60000),
(1,4,1,800),
(2,2,1,30000),
(2,4,1,800),
(3,5,1,1500),
(4,7,1,7000),
(5,8,1,350),
(6,10,1,4500),
(7,3,1,2000),
(8,9,1,900);

--data insertion into payments

INSERT INTO payments(order_id,payment_method,payment_status)
VALUES
(1,'Credit Card','Completed'),
(2,'UPI','Completed'),
(3,'Debit Card','Completed'),
(4,'Net Banking','Completed'),
(5,'UPI','Completed'),
(6,'Credit Card','Completed'),
(7,'Debit Card','Completed'),
(8,'UPI','Completed'),
(9,'Cash on Delivery','Pending'),
(10,'Credit Card','Completed');