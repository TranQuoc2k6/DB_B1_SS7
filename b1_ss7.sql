-- Giải thích bản chất toán học của toán tử = khi kết hợp với Subquery. Vì sao việc ông A có nhiều khóa học lại làm sập hệ thống?
-- Toán tử = trong SQL (và đại số quan hệ) là một toán tử so sánh vô hướng (scalar comparison operator).
--  mà khi ông A mở thêm lớp thì có nghĩ là subquery trả về nhiều hơn 1 giá  -> lỗi
-- phải dùng in để trả về nhiều giá trị
-- Nếu đây là câu lệnh trong code ứng dụng (Website/App), lỗi này sẽ khiến giao diện báo lỗi 500, treo, hoặc không hiển thị dữ liệu cho người dùng

drop database if exists b1_ss7;

create database b1_ss7;
use b1_ss7;


create table instructors (
	instructor_id int primary key,
    instructor_name varchar(100)
);

insert into instructors (instructor_id, instructor_name) 
values
	(1, 'Nguyen Van A'),
	(2, 'Tran Thi B'),
	(3, 'Le Van C'),
	(4, 'Pham Thi D'),
	(5, 'Tran Van A');

create table courses (
	course_id int primary key,
    course_name varchar(100) not null,
    price decimal(10,0) check(price >= 0),
    instructor_id int,
    foreign key (instructor_id) references instructors (instructor_id)
);

insert into courses (course_id, course_name, price, instructor_id)
values
	(101, 'Lap trinh C co ban', 500000, 1),
	(102, 'Lap trinh Java nang cao', 1800000, 2),
	(103, 'Co so du lieu SQL', 800000, 3),
	(104, 'Phat trien Web Fullstack', 1500000, 2),
	(105, 'Tri tue nhan tao co ban', 2000000, 4),
	(106, 'Phan tich du lieu voi Python', 1800000, 5),
	(107, 'Tieng Anh', 1500000, 5);

-- Tìm tất cả các khóa học trên hệ thống có mức giá bằng với mức giá của thầy A (id = 5)
select course_name, price
from courses
where price in (
	select price
    from courses
    where instructor_id = 5 
);