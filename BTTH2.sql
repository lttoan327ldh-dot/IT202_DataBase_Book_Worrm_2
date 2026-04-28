use Book_Worm;

insert into authors(full_name, birth_year, nationality) values
('Tác giả 1', 1980, 'Việt Nam'),
('Tác giả 2', 1990, 'Nhật Bản'),
('Tác giả 3', 1975, 'Hàn Quốc');

insert into books(book_name, category, author_id, price, publish_year) values
('Sách 1', 'Văn học', 3, 100000, 2020),
('Sách 2', 'Trinh thám', 1, 150000, 2021),
('Sách 3', 'Trinh thám', 2, 120000, 2019),
('Sách 4', 'Văn học', 1, 90000, 2022),
('Sách 5', 'Kỹ năng', 3, 85000, 2023),
('Sách 6', 'Kỹ năng', 2, 95000, 2018),
('Sách 7', 'Văn học', 1, 110000, 2020),
('Sách 8', 'Trinh thám', 1, 130000, 2021);

insert into customers(full_name, email, phone) values
('Khách hàng 1', 'kh1@gmail.com', '0123456781'),
('Khách hàng 2', 'kh2@gmail.com', '0123456782'),
('Khách hàng 3', 'kh3@gmail.com', '0123456783'),
('Khách hàng 4', 'kh4@gmail.com', '0123456784'),
('Khách hàng 5', 'kh5@gmail.com', '0123456785');

insert into customers(full_name, email, phone) values
('Khách hàng 6', 'kh1@gmail.com', '0123456786');

/* GIẢI THÍCH:
- khi chạy lệnh insert thứ 4, hệ thống sẽ báo lỗi: 0	13	11:41:59	insert into customers(full_name, email, phone) values
 ('Khách hàng 6', 'kh1@gmail.com', '0123456786')	Error Code: 1062. Duplicate entry 'kh1@gmail.com' for key 'customers.email'	0.015 sec.
- nguyên nhân: email 'kh1@gmail.com' đã tồn tại ở "Khách hàng 1".
- kết luận: ràng buộc unique hoạt động hiệu quả, ngăn chặn được việc nhập trùng lặp dữ liệu.
*/