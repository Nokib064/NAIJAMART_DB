CREATE DATABASE naijamart_db;
CHARACTER SET utf8mb4;
COLLATE utf8mb4_unicode_ci;

--Select the database after creating it
USE naijamart_db;

--CREATION OF products TABLE
CREATE TABLE products (
	id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );
--POPULATING THE TABLE WITH VALUS (Insert at least **10 different products** into the `products` table.)
INSERT INTO products (name, description, category, price, quantity)
VALUES ("HP ELITEBOOK 840 G1", "NOTHING", "ELECTRONICS", 140000, 5),
		("HP ELITEBOOK 840 G","LAPTOP COMPUTERS", "ELECTRONICS", 200000, 7),
        ("WATERMELON_JUICE", "A FRUIT JUICE MADR FROM WATERMELON","BEVERAGES", 7500, 10),
        ("RICE", "A TYPICAL NIGERIAN FOOD", "FOOD", 55000, 7),
        ("PLANTAIN CHIPS", "MADE FROM UNRIPE PLANTAIN", "SNACKS", 45000, 24),
        ("RECHARGEABLE LANTERN", "BINATONE PRODUCTS", "ELECTRONICS", 10000, 15),
        ("MOPPING STICK", "MOPS MADE OF STEEL RODS", "HOUSEHOLD ITEMS", 3500, 12),
        ("YAM FLOUR", "LACALLY MADE FLOUR FROM SAKI IN 25KG BAGS", "FOOD", 23000, 23),
        ("DIGITAL WALL CLOCK", "MODERN WALL CLOCK FOR NEW AGES", "HOUSEHOLD ITEM", 12000, 8),
        ("SEMOVITA", "PRODUCT FROM HONEYWELL", "FOOD", 5500, 34);

--Retrieve all products.     
SELECT * FROM products;

--Retrieve only the product names, prices and quantities.
SELECT name, price, quantity FROM products;

--Retrieve products belonging to a particular category.
SELECT * FROM products WHERE category = "ELECTRONICS";

--Retrieve products whose prices are above ₦5,000.
SELECT * FROM products WHERE PRICE > 5000;

-- Retrieve products with quantities below 10.
SELECT * FROM products WHERE quantity < 10;

--Display products alphabetically by name.
SELECT * FROM products ORDER BY name ASC;

--Display products from the most expensive to the cheapest.
SELECT * FROM products ORDER BY price DESC;

--Retrieve the 5 cheapest products.
SELECT * FROM products ORDER BY price ASC limit 5;

--Retrieve the 3 products with the highest stock quantities.
SELECT * FROM products ORDER BY quantity DESC LIMIT 3;

--Update the price of a particular product.
SELECT * FROM products WHERE id = 3;
UPDATE products SET price = 8000 WHERE id = 3;

--Update the quantity of a product
SELECT * FROM products WHERE id = 10;
UPDATE products SET quantity = 45
where id = 10;

--Change the category of a particular product.
SELECT * FROM products WHERE id = 6;
UPDATE products SET category = "HOUSEHOLD ITEM" WHERE id = 6;

--Delete a particular product using its ID.
SELECT * FROM products WHERE id = 9;
DELETE FROM products WHERE id = 9;

--Retrieve all products to verify that the product has been deleted.
SELECT * FROM products
