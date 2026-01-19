-- =========================
-- TABLE CREATION
-- =========================

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name TEXT NOT NULL,
    category_description TEXT
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    price DECIMAL(10,2) NOT NULL,
    quantity INTEGER,
    category_id INTEGER,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- =========================
-- INSERT DATA
-- =========================

INSERT INTO categories (category_name, category_description)
VALUES
  ('Electronics', 'Devices and gadgets'),
  ('Clothing', 'Apparel and accessories'),
  ('Home Appliances', 'Household devices');

INSERT INTO products (product_name, price, quantity, category_id)
VALUES
  ('Laptop', 999.99, 10, 1),
  ('Tablet', 299.99, 15, 1),
  ('Smartphone', 499.99, 25, 1),
  ('Headphones', 89.99, 50, 1),
  ('Smartwatch', 199.99, 30, 1),
  ('T-Shirt', 19.99, 100, 2),
  ('Jeans', 49.99, 60, 2),
  ('Refrigerator', 799.99, 5, 3),
  ('Microwave', 149.99, 20, 3);

INSERT INTO customers (customer_name, email)
VALUES
  ('Alice Johnson', 'alice@gmail.com'),
  ('Bob Smith', 'bob@gmail.com'),
  ('Charlie Brown', 'charlie@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount)
VALUES
  (1, '2024-01-15', 1299.98),
  (2, '2024-01-16', 49.99),
  (3, '2024-01-17', 899.99);

INSERT INTO order_items (order_id, product_id, quantity, price)
VALUES
  (1, 1, 1, 999.99),
  (1, 2, 1, 299.99),
  (2, 7, 1, 49.99),
  (3, 8, 1, 799.99),
  (3, 4, 1, 89.99);

INSERT INTO payments (order_id, payment_date, amount)
VALUES
  (1, '2024-01-15', 1299.98),
  (2, '2024-01-16', 49.99),
  (3, '2024-01-17', 899.99);

-- =========================
-- QUERIES
-- =========================

-- Total products sold
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name;

-- Total orders per customer
SELECT c.customer_name, COUNT(o.order_id) AS num_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name;

-- Total payments per order
SELECT o.order_id, SUM(p.amount) AS total_payments
FROM payments p
JOIN orders o ON p.order_id = o.order_id
GROUP BY o.order_id;

-- Revenue by category
SELECT cat.category_name,
       SUM(oi.quantity * oi.price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN categories cat ON p.category_id = cat.category_id
GROUP BY cat.category_name;
