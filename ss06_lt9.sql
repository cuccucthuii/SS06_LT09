CREATE TABLE Product (
     id SERIAL PRIMARY KEY,
     name VARCHAR(100),
     category VARCHAR(50),
     price NUMERIC(10, 2)
);

INSERT INTO Product (name, category, price) VALUES
    ('Laptop Dell XPS 15', 'Electronics', 35000000.00),
    ('Áo phông Basic Trắng', 'Fashion', 199000.00),
    ('Bàn phím cơ Logitech', 'Accessories', 1800000.00),
    ('Sách: SQL Toàn Tập', 'Books', 350000.00),
    ('Chuột Gaming Razer', 'Accessories', 950000.00);

CREATE TABLE OrderDetail (
     id SERIAL PRIMARY KEY,
     order_id INT,
     product_id INT,
     quantity INT
);

INSERT INTO OrderDetail (order_id, product_id, quantity) VALUES
     (1, 1, 1), -- Đơn 1: Laptop
     (1, 4, 3), -- Đơn 1: Sách
     (2, 2, 5), -- Đơn 2: Áo phông
     (3, 3, 1), -- Đơn 3: Bàn phím
     (3, 5, 2); -- Đơn 3: Chuột

-- Tính tổng doanh thu từng sản phẩm, hiển thị product_name, total_sales (SUM(price * quantity))
    select p.name, sum(o.quantity * p.price) as total_sales
        from product p
    join OrderDetail o on p.id = o.product_id
    group by p.id;

-- Tính doanh thu trung bình theo từng loại sản phẩm (GROUP BY category)
    select p.category, sum(o.quantity * p.price ) as total_revenue
        from product p
    join OrderDetail o on p.id = o.product_id
    group by p.category;

-- Chỉ hiển thị các loại sản phẩm có doanh thu trung bình > 20 triệu (HAVING)
select p.category, sum(o.quantity * p.price ) as total_revenue
from product p
         join OrderDetail o on p.id = o.product_id
group by p.category
having sum(o.quantity * p.price ) > 20000000;

-- Hiển thị tên sản phẩm có doanh thu cao hơn doanh thu trung bình toàn bộ sản phẩm (dùng Subquery)
select p.name, sum(p.price * o.quantity)
    from OrderDetail o
join product p on o.product_id = p.id
group by p.id
having sum(p.price * o.quantity) > (
    select avg(total)
        from (
            select sum(o.quantity * p.price) as total
                from OrderDetail o
            join product p on o.product_id = p.id
            group by o.product_id
        ) as avg
    );

-- Liệt kê toàn bộ sản phẩm và số lượng bán được (nếu có) – kể cả sản phẩm chưa có đơn hàng (LEFT JOIN)
select p.id, p.name, p.category, p.price, sum(o.quantity)
    from product p
left join OrderDetail o on p.id = o.product_id
group by p.id;