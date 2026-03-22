use x ;
create table users (
user_id int primary key,
email varchar(100),
password varchar(50),
created_at date
);
create table profiles (
profile_id int primary key,
user_id int unique,
username varchar(100),
bio varchar(100),
foreign key (user_id) references users(user_id)
);
create table follow (
follower_user_id int,
following_user_id int,
followed_at datetime,
primary key (follower_user_id, following_user_id),
foreign key (follower_user_id) references users(user_id),
foreign key (following_user_id) references users(user_id)
);
create table tweets (
tweets_id int primary key,
users_id int,
content varchar(280),
created_at datetime,
foreign key (users_id) references users(user_id)
);
create table likes (
like_id int primary key,
user_id int,
tweet_id int,
liked_at datetime,
foreign key (user_id) references users(user_id),
foreign key (tweet_id) references tweets(tweets_id)
);

insert into users
values 
(1,"Ahmed@gmail.com","123","2024-10-12"),
(2,"Saad@gmail.com","342","2021-08-10"),
(3,"Akho@gmail.com","562","2020-01-01"),
(4,"Khan2@gmail.com","987","2021-12-09"),
(5,"Ali@gmail.com","231","2024-08-10"),
(6,"Asjaad@gmail.com","901","2024-02-01"),
(7,"Ameer@gmail.com","490","2028-09-10"),
(8,"Wali@gmail.com","342","2023-11-16"),
(9,"Bilal@gmail.com","567","2024-04-17"),
(10,"Gameel@gmail.com","371","2025-12-10");

insert into profiles 
values 
(1,1,"Ahmed","hi"),
(2,2,"Saad","hello"),
(3,3,"Akho","Whatsapp"),
(4,4,"Khan","hola"),
(5,5,"Ali","Marhaba"),
(6,6,"Asjaad","Manaste"),
(7,7,"Ameer","Konichiwa"),
(8,8,"Wali","KhosAmdeed"),
(9,9,"Bilal","hi"),
(10,10,"Gameel","Hello");
insert into follow 
values 
(1,10,"2025-01-23"),
(2,9,"2024-12-21"),
(3,8,"2021-12-20"),
(4,7,"2022-10-23"),
(5,6,"2025-10-13"),
(6,4,"2029-12-09"),
(7,3,"2023-12-07"),
(8,2,"2028-10-21"),
(9,1,"2030-12-16"),
(10,1,"2025-12-12");

insert into tweets (tweets_id, users_id, content, created_at)
values
(1,1,'اول تغريدة لي 🔥','2024-03-01 10:00:00'),
(2,2,'قاعد اتعلم SQL','2024-03-01 11:30:00'),
(3,1,'اليوم كان يوم جميل','2024-03-02 09:15:00'),
(4,3,'احب البرمجة','2024-03-02 12:00:00'),
(5,4,'مشروع تويتر ممتع','2024-03-03 14:45:00'),
(6,2,'جربت JOIN اليوم 😎','2024-03-04 16:20:00'),
(7,5,'التركيز اهم شيء','2024-03-05 08:10:00'),
(8,1,'قاعد اطور مهاراتي','2024-03-06 20:00:00');
insert into likes (like_id, user_id, tweet_id, liked_at)
values
(1,1,2,'2024-03-01 12:00:00'),
(2,2,1,'2024-03-01 12:05:00'),
(3,3,1,'2024-03-01 12:10:00'),
(4,1,3,'2024-03-02 09:00:00'),
(5,4,2,'2024-03-02 10:30:00'),
(6,5,1,'2024-03-03 11:45:00'),
(7,2,3,'2024-03-03 14:00:00'),
(8,3,2,'2024-03-04 16:20:00');
select * from users ;
select * from profiles ;
select * from tweets ;
select * from follow ; 
select * from likes ; 
create view users_safe_view
as select 
user_id ,
email,
created_at,
password
from users;
select * from users_safe_view ;
DELIMITER //

CREATE PROCEDURE User_Follow(
    IN p_follower_username VARCHAR(50),
    IN p_following_username VARCHAR(50)
)
BEGIN
    DECLARE v_follower_id INT;
    DECLARE v_following_id INT;

    SELECT user_id INTO v_follower_id
    FROM profiles
    WHERE username = p_follower_username;

    SELECT user_id INTO v_following_id
    FROM profiles
    WHERE username = p_following_username;

    INSERT INTO follows (follower_user_id, following_user_id, followed_at)
    VALUES (v_follower_id, v_following_id, NOW());
END //

DELIMITER ;
