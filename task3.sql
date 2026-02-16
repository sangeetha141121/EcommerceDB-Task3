-- Create products table for practicing SELECT queries
CREATE TABLE products (
    id SERIAL PRIMARY KEY,          -- Unique product ID
    name VARCHAR(100) NOT NULL,     -- Product name
    category VARCHAR(50),           -- Product category
    price DECIMAL(10,2) NOT NULL,   -- Product price
    stock INT DEFAULT 0             -- Available stock
);
-- Insert sample products
INSERT INTO products (name, category, price, stock)
VALUES 
('Laptop', 'Electronics', 55000.00, 10),
('Shoes', 'Fashion', 2500.00, 50),
('Mobile Phone', 'Electronics', 30000.00, 20),
('Book', 'Stationery', 500.00, 100),
('Watch', 'Fashion', 7000.00, 0);
-- 1. Select all columns
SELECT * FROM products;

-- 2. Select specific columns
SELECT name, price FROM products;

-- 3. Filter rows using WHERE
SELECT * FROM products WHERE category = 'Electronics';

-- 4. Use AND / OR
SELECT * FROM products WHERE category = 'Fashion' AND price < 5000;

-- 5. Use LIKE for pattern matching
SELECT * FROM products WHERE name LIKE '%Phone%';

-- 6. Use BETWEEN for ranges
SELECT * FROM products WHERE price BETWEEN 2000 AND 10000;

-- 7. Sort results with ORDER BY
SELECT * FROM products ORDER BY price ASC;   -- ascending
SELECT * FROM products ORDER BY price DESC;  -- descending

-- 8. Limit output rows
SELECT * FROM products LIMIT 3;

-- 9. Use IN for multiple values
SELECT * FROM products WHERE category IN ('Electronics', 'Fashion');

-- 10. Use DISTINCT to remove duplicates
SELECT DISTINCT category FROM products;

-- 11. Aliasing columns
SELECT name AS product_name, price AS product_price FROM products;
