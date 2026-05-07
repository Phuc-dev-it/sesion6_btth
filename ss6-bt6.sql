create database session6_bt6;

use session6_bt6;

create table users(
	id int primary key auto_increment,
    full_name varchar(30) not null
);

create table hotels(
	id int primary key auto_increment,
    name varchar(20) not null,
    rating decimal(1,1) not null
);

create table bookings(
	id int primary key auto_increment,
    user_id int not null,
    hotel_id int not null,
    price decimal(10,4) not null check(price>=0),
    status enum('completed', 'cancelled'),
    
    foreign key(user_id) references users(id),
    foreign key(hotel_id) references hotels(id)
);

INSERT INTO users (full_name) VALUES
('Nguyễn Văn A'),
('Trần Thị B'),
('Lê Văn C'),
('Phạm Thị D'),
('Hoàng Văn E');

INSERT INTO hotels (name, rating) VALUES
('Sunrise Hotel', '5.0'),
('Moonlight Hotel', '4.0'),
('Ocean View Hotel', '5.0'),
('Mountain Retreat', '3.0'),
('City Center Hotel', '4.0');

INSERT INTO bookings (user_id, hotel_id, price, status) VALUES
(1, 2, 150.00, 'completed'),
(1, 3, 320.50, 'cancelled'),
(2, 1, 200.00, 'completed'),
(3, 4, 90.00, 'cancelled'),
(4, 5, 175.75, 'completed'),
(5, 1, 220.00, 'completed'),
(2, 3, 310.00, 'cancelled');

SELECT 
    u.full_name AS ten_khach_hang,
    h.rating AS hang_khach_san,
    SUM(b.price) AS tong_chi_tieu
FROM bookings b
JOIN users u 
    ON b.user_id = u.id
JOIN hotels h 
    ON b.hotel_id = h.id
WHERE 
    b.status = 'COMPLETED'
    AND b.price > 0
GROUP BY 
    u.id, u.full_name, h.rating
HAVING 
    SUM(b.price) > 50000000
ORDER BY 
    h.rating DESC,          -- 5 sao lên đầu
    tong_chi_tieu DESC;     -- trong cùng hạng: chi nhiều đứng trên