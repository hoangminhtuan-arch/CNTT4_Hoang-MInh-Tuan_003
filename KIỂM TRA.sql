create database buoi1;

use buoi1;

create table users(
	user_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null,
    account_type varchar(50) not null,
    join_date date not null,
    location varchar(100) not null
);

create table Auction_Items(
	item_id varchar(5) primary key,
    item_name varchar(100) not null unique,
    category varchar(50) not null,
    start_price decimal(15,2) not null check(start_price > 0),
    end_time datetime not null,
    `status` varchar(20) not null
    
);

create table bids(
	bid_id int auto_increment primary key,
    item_id varchar(5) not null,
    user_id varchar(5) not null,
    bid_amount decimal(15,2) not null check(bid_amount > 0),
    bid_time datetime not null,
    foreign key(item_id) references Auction_Items(item_id),
    foreign key (user_id) references users(user_id)
);

create table Winners(
	winner_id int auto_increment primary key,
    item_id varchar(5) not null,
    user_id varchar(5) not null,
    final_price decimal(15,2) not null,
    win_date date not null
);

insert into users(user_id, full_name, email , phone , account_type , join_date)
values
('U01', 'Nguyễn Anh Quân', 'quan.na@gmail.com', '0912345678', 'Premium', '2025-01-10'),
('U02', 'Trần Minh Tú', 'tu.tm@gmail.com', '0987654321', 'Standard', '2025-02-15'),
('U03', 'Lê Thu Thủy', 'thuy.lt@gmail.com', '0978123456', 'Premium', '2025-03-20'),
('U04', 'Phạm Gia Bảo', 'bao.pg@gmail.com', '0909876543', 'Standard', '2025-04-12');

insert into Auction_Items(item_id, item_name, category, start_price, end_time, `status`)
values
('I01', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
('I02', 'Tranh sơn dầu Phố Cổ', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
('I03', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'),
('I04', 'Rượu vang đỏ 1990', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');

insert into bids(bid_id, item_id ,user_id , bid_amount, bid_time)
 values
(1, 'I01', 'U01', 55000000, '2025-11-10 09:00:00'),
(3, 'I01', 'U03', 60000000, '2025-11-11 14:00:00'),
(4, 'I03', 'U04', 36000000, '2025-11-12 08:00:00'),
(5, 'I02', 'U01', 17500000, '2025-11-12 15:20:00');

update Auction_Items
set start_price = start_price + (start_price * 0.15)
where item_id = 'I01';

update users
set account_type = 'vip'
where user_id = 'U02';

delete from bids
where bid_amount < 15000000;
-- Truy vấn dữ liệu cơ bản
select * from Auction_Items
where category = 'Tech'
or category = 'Jewelry';

select full_name, email from users
where full_name like '%a%';

select item_id, item_name, end_time from Auction_Items
order by end_time asc;

select * from Auction_Items
order by start_price desc
limit 3;

 select item_name, category from Auction_Items
 limit 2
 offset 1;
 
 update `auction_items` 
 set start_price = start_price - (start_price * 0.1)
 where time(end_time) < '12:00:00';
 
 update users 
 set full_name = lower(full_name);
 
 delete from Auction_Items
 where `status` =  'Canceled';
 
 -- Truy van du lieu nang cao
 select  b.bid_id, u.full_name, i.item_name, b.bid_amount
 from bids b
 join users u on b.user_id = u.user_id
 join Auction_Items i on b.item_id = i.item_id
 where i.status = 'active';
 
 select i.item_id, u.full_name as Nguoi_tra_gia, i.item_name 
 from bids b
right join users u on b.user_id = u.user_id
right join Auction_Items i on b.item_id = i.item_id;

select i.item_id, i.item_name, i.category, sum(b.bid_amount) as total_bid
from bids b
join Auction_Items i on b.item_id = i.item_id
group by i.item_id;

SELECT 
    u.user_id,
    u.full_name,
    COUNT(b.item_id) AS total_items
FROM bids b
JOIN users u ON b.user_id = u.user_id
GROUP BY u.user_id, u.full_name
HAVING COUNT(b.item_id) >= 2;

SELECT bid_id,item_id,user_id,bid_amount,bid_time
FROM bids
WHERE bid_amount < (
    SELECT AVG(bid_amount) 
    FROM bids
);
 
 
 



