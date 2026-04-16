CREATE DATABASE db_thoitrang;
USE db_thoitrang;
DROP TABLE PRODUCTS;
CREATE TABLE PRODUCTS (
	product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    product_size ENUM('M', 'L', 'XL'),
    product_price DECIMAL(10,2) NOT NULL
);

INSERT INTO PRODUCTS (product_id, product_name, product_size, product_price)
VALUES 
("P01", "Áo sơ mi trắng", "L", 250000),
("P02", "Quần Jean xanh", "M", 450000),
("P03", "Áo thun Basic", "XL", 150000),
("P04", "Áo hoodie", NULL, -200000);
        
UPDATE PRODUCTS
SET product_price = 400000
WHERE product_id = "P02";

UPDATE PRODUCTS
SET product_price = product_price * 1.1;

DELETE FROM PRODUCTS
WHERE product_id = "P03";

SELECT * FROM PRODUCTS;
SELECT product_name, product_size FROM PRODUCTS;
SELECT * FROM PRODUCTS WHERE product_price > 300000;