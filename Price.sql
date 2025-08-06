CREATE TABLE IF NOT EXISTS product (
    Pro_id TEXT PRIMARY KEY,
    Pro_name TEXT,
    Pro_price INTEGER,
    Pro_com TEXT
);

INSERT INTO product(Pro_id,Pro_name,Pro_price,Pro_com ) VALUES
    ("101",'Mother board', 3200, '15'),
    ("102",'key board', 450, '16'),
    ("103",'Zip drive', 320, '14'),
    ("104",'Moniter', 5000, '11'),
    ("105",'DVD drive', 1200, '12'),
    ("106",'CD drive', 1000, '13'),
    ("107",'Printer', 2950, '19'),
    ("108",'Mouse', 150, '21'),
    ("109",'Refil cartridge', 500, '10');

SELECT Pro_name, Pro_price
    FROM product
    WHERE Pro_price = 
        (SELECT MIN(Pro_price) FROM product);

SELECT Pro_name, Pro_price
    FROM product
    WHERE Pro_price = 
        (SELECT MAX(Pro_price) FROM product);