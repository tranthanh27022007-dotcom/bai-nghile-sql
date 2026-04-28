create database if not exists de3;
use de3;

-- 1.  Bảng Users (Người dùng)
create table Users (
	user_id VARCHAR(5) primary key not null,
	full_name VARCHAR(100) not null,
	email VARCHAR(100) unique not null,
	phone VARCHAR(15) not null,
	account_type VARCHAR(50) not null,
	join_date DATE not null
);
-- 2. Bảng Auction_Items (Sản phẩm đấu giá)
create table Auction_Items (
	item_id VARCHAR(5) primary key not null,
	item_name VARCHAR(100) unique not null,
	category VARCHAR(50) not null,
	start_price DECIMAL(15,2) not null,
	end_time DATETIME not null,
	status VARCHAR(20)
);
-- 3. Bảng Bids (Lượt trả giá)
create table Bids (
	bid_id INT primary key not null auto_increment,
	item_id VARCHAR(5) not null,
    foreign key (item_id) references Auction_Items(item_id),
	user_id VARCHAR(5) not null,
    foreign key (user_id) references Users(user_id),
	bid_amount DECIMAL(15,2) not null,
	bid_time DATETIME not null
);
-- 4. Bảng Winners (Người thắng cuộc)
create table Winners (
	winner_id INT primary key not null auto_increment,
	item_id VARCHAR(5) not null,
    foreign key (item_id) references Auction_Items(item_id),
	user_id VARCHAR(5) not null,
    foreign key (user_id) references Users(user_id),
	final_price DECIMAL(15,2) not null,
	win_date DATE not null
);
-- 2
ALTER TABLE Users
MODIFY COLUMN user_id VARCHAR(5) unique NOT NULL;
ALTER TABLE Auction_Items
MODIFY COLUMN item_id VARCHAR(5) unique NOT NULL;
-- 3
insert into Users (user_id, full_name, email, phone, account_type, join_date)
values
	('U01', 'Nguyễn Anh Quân', 'quan.na@gmail.com', '0912345678', 'Premium', '2025-01-10'),
    ('U02', 'Trần Minh Tú', 'tu.tm@gmail.com', '0987654321', 'Standard', '2025-02-15'),
    ('U03', 'Lê Thu Thủy', 'thuy.lt@gmail.com', '0978123456', 'Premium', '2025-03-20'),
    ('U04', 'Phạm Gia Bảo', 'bao.pg@gmail.com', '0909876543', 'Standard', '2025-04-12');
select * from Users;
insert into Auction_Items (item_id, item_name, category, start_price, end_time, status)
values
	('I01', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
    ('I02', 'Tranh sơn dầu Phố Cổ', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
    ('I03', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'),
    ('I04', 'Rượu vang đỏ 1990', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');
select * from Auction_Items;
insert into Bids (item_id, user_id, bid_amount, bid_time)
values
	('I01', 'U01', 55000000, '2025-11-10 09:00:00'),
    ('I02', 'U02', 16000000, '2025-11-10 10:30:00'),
    ('I01', 'U03', 60000000, '2025-11-11 14:00:00'),
    ('I03', 'U04', 36000000, '2025-11-12 08:00:00'),
    ('I02', 'U01', 17500000, '2025-11-12 15:20:00');
select * from Bids;
-- 4
update auction_items
set start_price = start_price * 1.15
where item_id = 'I01';
-- 5
update users
set account_type = 'VIP' 
where user_id = 'U02';
-- 6
delete from bids
where bid_amount < 15000000;
-- 7
ALTER TABLE bids
ADD CONSTRAINT chk_bid_amount
CHECK (bid_amount > 0);
-- 8
ALTER TABLE auction_items
MODIFY COLUMN status VARCHAR(20) default('active') NOT NULL;
-- 9
ALTER TABLE users
ADD COLUMN location  VARCHAR(100);
-- phần 2
-- 10
select * from Auction_Items
where category = 'Tech'
or category = 'Jewelry';
-- 11
select full_name, email from users
where full_name like '%a%';
-- 12
select item_id, item_name, end_time from auction_items
order by end_time asc;
-- 13
select * from auction_items
order by start_price desc
limit 3;
-- 14
select item_name, category from auction_items
limit 2 offset 1;
-- 15
update auction_items
set start_price = start_price * 0.9
where time(end_time) < '12:00:00';
-- 16
update users
set full_name = lower(full_name);
-- 17
delete from bids
where item_id in (select item_id from auction_items where status = 'canceled');
delete from auction_items
where status = 'canceled';
-- phần 3
-- 18
select bid_id, full_name, item_name, bid_amount from users as u
join bids as b
on b.user_id = u.user_id
join auction_items as a
on a.item_id = b.item_id
where status = 'Active';
-- 19
select a.item_name, u.full_name
from auction_items a
left join bids as b on a.item_id = b.item_id
left join users as u on b.user_id = u.user_id;
-- 20
select item_id, sum(bid_amount) as tong
from bids
group by item_id;
-- 22
select *
from bids
where bid_amount < (select avg(bid_amount) from bids);
-- 23

-- 24
select *
from auction_items
where month(end_time) = 11
and year(end_time) = 2025;