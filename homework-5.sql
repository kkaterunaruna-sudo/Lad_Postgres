create table authors(
id serial primary key,
name VARCHAR(100) not null,
email VARCHAR(100) not null unique 

);

create table posts(
id serial primary key,
title VARCHAR(150) not null,
content text  not null,
author_id integer references authors(id) on delete restrict

);

insert into authors(name, email)
values ('Саша', 'Саша@mail.com'),('Паша', 'Паша@mail.com');


insert into posts(title, content, author_id)
values ('Математика', 'Что такое математика?', 1),
('Информатика', 'Что такое информатика?', 2),
('Музыка', 'Что такое музыка?', 1),
('Менеджмент', 'Что такое менеджмент?', 2);

select p.title, a.name as author
from posts as p
left join authors as a on a.id = p.author_id;

insert into posts(title, content)
values ('not null', 'Что такое not null?');


create table categories (
id serial primary key,
name VARCHAR(50) not null,
slug VARCHAR(100) not null unique 
);

alter table posts add column category_id integer references categories (id) on delete  set null;

insert into categories(name, slug)
values ('Учебники', 'uchebniki'),
('Предметы', 'predmety');

update posts 
set category_id = 1
where id = 1;


update posts 
set category_id = 1
where id = 2;

update posts 
set category_id = 2
where id = 3;


select p.title, c.name as category
from posts as p
left join categories as c on c.id = p.category_id;

delete from categories 
where id = 2;


create table tags(
id serial primary key,
name VARCHAR(50) not null unique 
);

create table posts_tags(
post_id integer not null references posts(id) on delete cascade,
tag_id integer not null references tags(id) on delete cascade,
primary key (post_id, tag_id)
);

insert into tags (name)
values ('точно'), ('интересно'), ('странно');

insert into posts_tags(post_id, tag_id)
values (1, 1), (1, 3),(2, 1),(2, 2);

select p.title, t.name as tag
from posts as p
join posts_tags  as pt on pt.post_id = p.id
join tags as t on t.id = pt.tag_id
order by p.title, tag;


select count(pt.post_id) as posts_count, t.name as tag
from tags as t
left join posts_tags as pt on  pt.tag_id = t.id
group by tag 
order by posts_count desc;

alter table posts add column views integer;

alter table posts add constraint chk_views_not_negative check (views >=0);

alter table posts add column rating numeric(3,1);

alter table posts add constraint chk_rating_range check (rating between 0 and 5);

alter table posts add constraint uq_author_title unique (author_id, title);

create index indx_posts_author on posts (author_id);

create index indx_posts_category on posts (category_id);

create index indx_posts_title on posts (title);
 

explain select  * from posts 
where title = 'Математика'

/*| `RESTRICT` (по умолчанию, фактически `NO ACTION`) | **удалить нельзя**, пока есть зависимые строки | когда данные связаны жёстко: без автора пост бессмыслен |
| `CASCADE` | удалятся **зависимые строки заодно** | когда зависимость «безусловная»: нет поста — нет тегов связи |
| `SET NULL` | внешний ключ станет `NULL` (а колонка — `NULL`-able) | когда «родитель» может исчезнуть, а «ребёнок» остаётся (автор удалён, пост «анонимный») |
> `CASCADE` удаляет **цепочкой**, а это опасно: `ON DELETE CASCADE` на `posts` может снести посты, а следом и теги связи, если посты сами под `CASCADE`. Всегда явно спрашивайте себя: «А что именно я удаляю, когда удаляю автора?». Бездумный `CASCADE` — классический источник «потерянных» данных.*/


CREATE TABLE bad_posts_3nf (
    id SERIAL PRIMARY KEY,
    title TEXT,
    category_name TEXT,      
    category_slug TEXT       
);



create table categories_1 (
id serial primary key,
name VARCHAR(50) not null
);

create table posts_1(
id serial primary key,
title VARCHAR(150) not null,
categ_id integer references categories_1 (id) on delete  restrict
);

insert into categories_1 (name)
values ('Школьный предмет');

insert into posts_1 (title, categ_id)
values ('Математика', 1);

delete from categories_1 where id = 1;
/*Удалить категорию нельзя*/



create table categories_2 (
id serial primary key,
name VARCHAR(50) not null
);

create table posts_2(
id serial primary key,
title VARCHAR(150) not null,
categ_id integer references categories_2 (id) on delete  cascade
);
/*зависимый пост удалился*/

insert into categories_2 (name)
values ('Школьный предмет');

insert into posts_2 (title, categ_id)
values ('Математика', 1);

delete from categories_2 where id = 1;


create table categories_3 (
id serial primary key,
name VARCHAR(50) not null
);

create table posts_3 (
id serial primary key,
title VARCHAR(150) not null,
categ_id integer references categories_3 (id) on delete  set null
);

insert into categories_3 (name)
values ('Школьный предмет');

insert into posts_3 (title, categ_id)
values ('Математика', 1);

delete from categories_3 where id = 1;
select from posts_3;

drop table if exists posts_3;
drop table if exists categories_3;

create table categories_3 (
id serial primary key,
name VARCHAR(50) not null
);

create table posts_3 (
id serial primary key,
title VARCHAR(150) not null,
categ_id integer references categories_3 (id) on delete  set null
);

insert into categories_3 (name)
values ('Школьный предмет');

insert into posts_3 (title, categ_id)
values ('Математика', 1);

delete from categories_3 where id = 1;
select from posts_3;
/*пост остался в базе связь с категорией null*/




























