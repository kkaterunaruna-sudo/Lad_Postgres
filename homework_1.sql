create table tags (
id serial primary key,
name VARCHAR(100) not null unique,
slug VARCHAR(100) not null
);

create table post_tags (
PRIMARY KEY (post_id, tag_id),
post_id integer not null references posts(id) on delete cascade,
tag_id integer not null references tags(id) on delete cascade
);

select * from posts;

insert into tags(name, slug) values 
('Базы данных', 'databases'),
('Новости', 'news'),
('Python', 'python');

insert into post_tags (post_id, tag_id) values 
(1, 1),
(2, 2),
(3, 3),
(4, 2);

select * from post_tags;
/*
Задание 4:
SERIAL — это псевдотип (обёртка) над обычным типом INTEGER.
Когда мы создаём колонку id SERIAL, PostgreSQL автоматически создаёт 
специальный объект-счётчик (последовательность) через CREATE SEQUENCE 
и назначает колонке значение по умолчанию: DEFAULT nextval('имя_последовательности').
 
Когда мы делаем INSERT и не указываем id, PostgreSQL сам вызывает функцию nextval(), 
которая берёт следующее число из счётчика, увеличивает его на 1 и подставляет в строку.
*/

/*
Задание 5:
 После удаления контейнера и запуска нового с тем же флагом -v (volume) все базы данных, 
таблицы и записи полностью сохранились.

*/