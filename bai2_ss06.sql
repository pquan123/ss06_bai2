/*
Query lỗi vì:

SELECT hotel_id, room_name, MIN(price)
FROM Rooms
GROUP BY hotel_id;

- GROUP BY hotel_id → mỗi khách sạn là 1 nhóm
- Mỗi nhóm có nhiều room_name khác nhau

=> room_name:
- Không phải hàm tổng hợp
- Không nằm trong GROUP BY

=> Database không biết chọn room_name nào
=> Kết quả không xác định (non-deterministic)

=> MySQL Strict Mode báo lỗi ONLY_FULL_GROUP_BY
*/
CREATE DATABASE sesion06;
USE sesion06;
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT,
    room_name VARCHAR(100),
    price INT
);
INSERT INTO Rooms (hotel_id, room_name, price) VALUES
(1, 'Phòng VIP', 500000),
(1, 'Phòng Thường', 300000),
(1, 'Phòng Deluxe', 700000),

(2, 'Phòng Standard', 600000),
(2, 'Phòng Basic', 500000),

(3, 'Phòng A', 250000),
(3, 'Phòng B', 400000);

-- Câu truy vấn đúng:
SELECT hotel_id, MIN(price) AS min_price
FROM Rooms
GROUP BY hotel_id;