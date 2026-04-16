/*Em đã hoàn thành hệ thống quản lý shop thời trang với các bước tối ưu sau:

Bảo vệ dữ liệu: Sử dụng CHECK (price >= 0) để đảm bảo hệ thống không bao giờ chấp nhận các mức giá âm vô lý từ khâu nhập liệu.

Thao tác chính xác: Mọi lệnh sửa đổi (UPDATE) và xóa (DELETE) đều sử dụng khóa chính product_id trong mệnh đề WHERE để đảm bảo tác động đúng đối tượng, không gây ảnh hưởng đến các sản phẩm khác.

Tối ưu truy vấn: Các câu lệnh SELECT được tinh chỉnh để chỉ lấy các cột cần thiết (như Tên và Size cho việc in nhãn), giúp giảm tải cho hệ thống khi danh sách sản phẩm lớn dần theo thời gian.*/

CREATE DATABASE IF NOT EXISTS FashionShop;
USE FashionShop;
CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY, 
    product_name VARCHAR(255) NOT NULL, 
    size VARCHAR(10),                   
    price DECIMAL(18, 2) CHECK (price >= 0) 
);
INSERT INTO products (product_id, product_name, size, price)
VALUES 
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, 0); 
UPDATE products 
SET price = 400000 
WHERE product_id = 'P02';
UPDATE products 
SET price = price * 1.1;
DELETE FROM products 
WHERE product_id = 'P03';
SELECT * FROM products;
SELECT product_name, size FROM products;
-- 3. Tìm sản phẩm giá > 300.000
SELECT * FROM products 
WHERE price > 300000;