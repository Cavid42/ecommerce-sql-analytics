-- Insert sample data for analysis

-- Suppliers
INSERT INTO suppliers (supplier_name, contact_person, email, phone, city) VALUES
('TechImport Azerbaijan', 'Ali Mammadov', 'ali@techimport.az', '+994501234567', 'Baku'),
('Furniture World', 'Nigar Aliyeva', 'nigar@furnitureworld.az', '+994502345678', 'Ganja'),
('ElectroMarket', 'Rashad Hasanov', 'rashad@electromarket.az', '+994503456789', 'Sumgayit');

-- Products
INSERT INTO products (product_name, category, subcategory, unit_price, cost_price, stock_quantity, supplier_id) VALUES
('iPhone 15 Pro', 'Electronics', 'Smartphones', 2499.99, 1800.00, 50, 1),
('Samsung Galaxy S24', 'Electronics', 'Smartphones', 1999.99, 1500.00, 75, 1),
('HP Pavilion Laptop', 'Electronics', 'Computers', 1299.99, 900.00, 30, 1),
('Office Desk', 'Furniture', 'Office', 299.99, 180.00, 25, 2),
('Gaming Chair', 'Furniture', 'Office', 199.99, 120.00, 40, 2),
('Coffee Machine', 'Home Appliances', 'Kitchen', 399.99, 250.00, 20, 3);

-- Customers
INSERT INTO customers (first_name, last_name, email, phone, registration_date, city, customer_segment) VALUES
('Mehdi', 'Hasanov', 'mehdi@email.com', '+994501111111', '2023-01-15', 'Baku', 'VIP'),
('Leyla', 'Aliyeva', 'leyla@email.com', '+994502222222', '2023-03-20', 'Baku', 'Regular'),
('Elvin', 'Ismayilov', 'elvin@email.com', '+994503333333', '2024-01-10', 'Ganja', 'New'),
('Aysel', 'Mammadova', 'aysel@email.com', '+994504444444', '2022-11-05', 'Sumgayit', 'Regular');

-- Orders
INSERT INTO orders (customer_id, order_date, status, total_amount, payment_method, shipping_city) VALUES
(1, '2024-01-15', 'Delivered', 2499.99, 'Credit Card', 'Baku'),
(2, '2024-01-20', 'Shipped', 1299.99, 'Bank Transfer', 'Baku'),
(1, '2024-02-10', 'Delivered', 199.99, 'Credit Card', 'Baku'),
(3, '2024-02-15', 'Processing', 299.99, 'Cash on Delivery', 'Ganja'),
(4, '2024-02-20', 'Pending', 599.98, 'Credit Card', 'Sumgayit');

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 2499.99, 0),
(2, 3, 1, 1299.99, 0),
(3, 5, 1, 199.99, 10),
(4, 4, 1, 299.99, 5),
(5, 6, 1, 399.99, 0),
(5, 5, 1, 199.99, 0);