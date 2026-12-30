-- PROJECT 4: WHOLESALE MANAGEMENT SYSTEM

-- 1. Create Database
DROP DATABASE IF EXISTS wholesale_management_db;

CREATE DATABASE wholesale_management_db;

USE wholesale_management_db;


-- 2. Create Suppliers Table
CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50)
);


-- 3. Create Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50)
);


-- 4. Create Categories Table
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);


-- 5. Create Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    supplier_id INT,
    purchase_price DECIMAL(10,2),
    selling_price DECIMAL(10,2),
    stock_quantity INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);


-- 6. Create Purchases Table
CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_id INT,
    purchase_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);


-- 7. Create Purchase Details Table
CREATE TABLE purchase_details (
    purchase_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    purchase_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY (purchase_id) REFERENCES purchases(purchase_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- 8. Create Sales Table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    sale_date DATE,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


-- 9. Create Sales Details Table
CREATE TABLE sales_details (
    sales_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    sale_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- 10. Insert Suppliers
INSERT INTO suppliers
(supplier_name, email, phone, city)
VALUES
('ABC Traders', 'abc@gmail.com', '9876543210', 'Hyderabad'),
('Global Suppliers', 'global@gmail.com', '9876543211', 'Vijayawada'),
('Sri Enterprises', 'sri@gmail.com', '9876543212', 'Chennai'),
('Metro Distributors', 'metro@gmail.com', '9876543213', 'Bangalore'),
('National Traders', 'national@gmail.com', '9876543214', 'Mumbai');


-- 11. Insert Customers
INSERT INTO customers
(customer_name, email, phone, city)
VALUES
('Rahul Stores', 'rahul@gmail.com', '9123456780', 'Hyderabad'),
('Priya Mart', 'priya@gmail.com', '9123456781', 'Vijayawada'),
('Kiran Wholesale', 'kiran@gmail.com', '9123456782', 'Kadapa'),
('Sneha Supermarket', 'sneha@gmail.com', '9123456783', 'Bangalore'),
('Arjun Retailers', 'arjun@gmail.com', '9123456784', 'Chennai');


-- 12. Insert Categories
INSERT INTO categories (category_name)
VALUES
('Groceries'),
('Electronics'),
('Clothing'),
('Stationery'),
('Household');


-- 13. Insert Products
INSERT INTO products
(product_name, category_id, supplier_id,
purchase_price, selling_price, stock_quantity)
VALUES
('Rice Bag', 1, 1, 900, 1100, 100),
('Mobile Phone', 2, 2, 12000, 14500, 50),
('Cotton Shirts', 3, 3, 300, 450, 80),
('Notebook Pack', 4, 4, 100, 150, 200),
('Cooking Oil', 5, 5, 120, 160, 150);


-- 14. Insert Purchases
INSERT INTO purchases
(supplier_id, purchase_date, total_amount)
VALUES
(1, '2026-12-01', 9000),
(2, '2026-12-02', 24000),
(3, '2026-12-03', 6000),
(4, '2026-12-04', 5000),
(5, '2026-12-05', 6000);


-- 15. Insert Purchase Details
INSERT INTO purchase_details
(purchase_id, product_id, quantity, unit_price, subtotal)
VALUES
(1, 1, 10, 900, 9000),
(2, 2, 2, 12000, 24000),
(3, 3, 20, 300, 6000),
(4, 4, 50, 100, 5000),
(5, 5, 50, 120, 6000);


-- 16. Insert Sales
INSERT INTO sales
(customer_id, sale_date, total_amount, payment_status)
VALUES
(1, '2026-12-10', 11000, 'Paid'),
(2, '2026-12-11', 14500, 'Paid'),
(3, '2026-12-12', 4500, 'Pending'),
(4, '2026-12-13', 3000, 'Paid'),
(5, '2026-12-14', 3200, 'Pending');


-- 17. Insert Sales Details
INSERT INTO sales_details
(sale_id, product_id, quantity, unit_price, subtotal)
VALUES
(1, 1, 10, 1100, 11000),
(2, 2, 1, 14500, 14500),
(3, 3, 10, 450, 4500),
(4, 4, 20, 150, 3000),
(5, 5, 20, 160, 3200);


-- 18. Display Suppliers
SELECT * FROM suppliers;


-- 19. Display Customers
SELECT * FROM customers;


-- 20. Display Categories
SELECT * FROM categories;


-- 21. Display Products
SELECT * FROM products;


-- 22. Display Purchases
SELECT * FROM purchases;


-- 23. Display Purchase Details
SELECT * FROM purchase_details;


-- 24. Display Sales
SELECT * FROM sales;


-- 25. Display Sales Details
SELECT * FROM sales_details;


-- 26. Product and Supplier Details
SELECT
p.product_name,
s.supplier_name,
p.purchase_price,
p.selling_price
FROM products p
JOIN suppliers s
ON p.supplier_id = s.supplier_id;


-- 27. Product and Category Details
SELECT
p.product_name,
c.category_name,
p.stock_quantity
FROM products p
JOIN categories c
ON p.category_id = c.category_id;


-- 28. Customer Sales Details
SELECT
c.customer_name,
s.sale_id,
s.sale_date,
s.total_amount,
s.payment_status
FROM customers c
JOIN sales s
ON c.customer_id = s.customer_id;


-- 29. Total Suppliers
SELECT COUNT(*) AS total_suppliers
FROM suppliers;


-- 30. Total Customers
SELECT COUNT(*) AS total_customers
FROM customers;


-- 31. Total Products
SELECT COUNT(*) AS total_products
FROM products;


-- 32. Total Purchase Amount
SELECT SUM(total_amount) AS total_purchase_amount
FROM purchases;


-- 33. Total Sales Amount
SELECT SUM(total_amount) AS total_sales_amount
FROM sales;


-- 34. Highest Selling Price
SELECT MAX(selling_price) AS highest_selling_price
FROM products;


-- 35. Average Selling Price
SELECT AVG(selling_price) AS average_selling_price
FROM products;


-- 36. Low Stock Products
SELECT *
FROM products
WHERE stock_quantity < 60;


-- 37. Products Above 500
SELECT *
FROM products
WHERE selling_price > 500;


-- 38. Total Quantity Sold
SELECT SUM(quantity) AS total_quantity_sold
FROM sales_details;


-- 39. Customer-wise Sales
SELECT
c.customer_name,
SUM(s.total_amount) AS total_sales
FROM customers c
JOIN sales s
ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name;


-- 40. Supplier-wise Purchases
SELECT
sp.supplier_name,
SUM(p.total_amount) AS total_purchases
FROM suppliers sp
JOIN purchases p
ON sp.supplier_id = p.supplier_id
GROUP BY sp.supplier_id, sp.supplier_name;


-- 41. Pending Payments
SELECT *
FROM sales
WHERE payment_status = 'Pending';


-- 42. Paid Sales
SELECT *
FROM sales
WHERE payment_status = 'Paid';


-- 43. Update Product Stock
UPDATE products
SET stock_quantity = 120
WHERE product_id = 1;


-- 44. Display Products by Price
SELECT *
FROM products
ORDER BY selling_price DESC;


-- 45. Product Profit
SELECT
product_name,
(selling_price - purchase_price) AS profit_per_unit
FROM products;


-- 46. Total Profit per Product
SELECT
product_name,
(selling_price - purchase_price) * stock_quantity AS stock_profit
FROM products;