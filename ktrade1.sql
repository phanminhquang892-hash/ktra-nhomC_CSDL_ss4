create database blogmanager;
use blogmanager;


-- Câu 1
create table Categories(
	categories_id int primary key auto_increment not null,
    categories_name varchar(100) not null unique,
    category_description varchar(255) ,
    category_status int not null default 1
    
);

create table Posts(
	post_id int primary key auto_increment,
    post_title varchar(150) not null,
    post_content varchar(255) not null,
    post_status int not null default 1,
    categories_id int not null,
    foreign key (categories_id) references Categories(categories_id)
);
alter table Posts
add created_at datetime default current_timestamp;

alter table Posts
modify post_content text;


-- câu 2
insert into Categories (categories_name , category_description ,category_status)
values ('công nghệ', 'tin tức công nghệ', 1),
		('giáo dục', 'bài viết giáo dục', 1),
		('giải trí', 'tin tức giải trí', 0);
        
insert into Posts (post_title, post_content, post_status, categories_id) 
values	('bài 1', 'đi học', 1, 1 ),
		('bài 2', ' đi du lịch', 1, 2 ),
		('bài 3', 'Phát triển Chip ', 0, 1 ),
		('bài 4', 'Làm bài tập', 1, 3 ),
		('bài 5', 'đi bộ hồ tâydivhufuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuufvfdvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvẻtgashbfffffffffffuhridiuvhdfbvibfcweuibfweifbweuibfweuibfeuifvvvvvvvvvvvvvvvvvvvvvvieraaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', 1, 2 );
        
-- Câu 3
select post_id, post_title, post_content, post_status, categories_id, created_at from posts;

select post_id, post_title, post_content, post_status, categories_id, created_at from posts
where post_status = 1;

select post_id, post_title, post_content, post_status, categories_id, created_at from posts
where categories_id = 1;

select ppost_title from posts;

-- Câu 4
update Posts
set post_title = 'hello ' where post_id = 1;

update Posts
set post_status = 0 where  categories_id = 2;

-- Câu 5
delete from posts
where post_status = 0;

delete from categories
where categories_id = 1;

drop database blogmanager;