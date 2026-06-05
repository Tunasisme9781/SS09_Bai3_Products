CREATE SCHEMA ss9_bai3;

-- Bảng Products
CREATE TABLE ss9_bai3.products (
                                   product_id SERIAL PRIMARY KEY,
                                   category_id INT NOT NULL,
                                   price NUMERIC(12,2) NOT NULL CHECK (price > 0),
                                   stock_quantity INT NOT NULL CHECK (stock_quantity >= 0)
);

-- Thêm 100 bản ghi
INSERT INTO ss9_bai3.products(category_id, price, stock_quantity)
SELECT
    (RANDOM() * 9 + 1)::INT,
    ROUND((10000 + RANDOM() * 990000)::NUMERIC, 2),
    (RANDOM() * 100)::INT
FROM generate_series(1,100);

-- Tạo Clustered Index trên cột category_id
CREATE INDEX idx_products_category
    ON ss9_bai3.products(category_id);

CLUSTER ss9_bai3.products
USING idx_products_category;

-- Tạo Non-clustered Index trên cột price
CREATE INDEX idx_products_price
    ON ss9_bai3.products(price);

-- Truy vấn tìm sản phẩm theo category_id
-- và sắp xếp theo price

SELECT *
FROM ss9_bai3.products
WHERE category_id = 3
ORDER BY price;

-- Xem kế hoạch thực thi truy vấn

EXPLAIN ANALYZE
SELECT *
FROM ss9_bai3.products
WHERE category_id = 3
ORDER BY price;