select * from posts;
/* Задание 1 Выборка заголовков и просмотров всех опубликованных статей из категории 2 по убыванию  */
select title, views from posts 
where category_id = 2 and published = true 
order by views desc ;
/* Вспомогательный запрос. Добавление неопубликованных статей*/
insert into posts (author_id, category_id, body, title, views, published) values 
(2, 3, 'изучаем массивы', 'массивы', 40, false),
(1, 1, 'создание таблиц ', 'таблицы', 70, false),
(2, 2, 'лучший сериал года', 'сериал', 100, false),
(2, 2, 'лучший боевик года', 'боевик',90, false);


select * from categories

select * from authors; 
/* Задание 2 Выборка 3 свежих неопубликованных статей*/
select title, create_at 
from posts
where published = false 
order by create_at desc, id desc
LIMIT 3;

/* Задание 3 Добавление  нового автора и  его статьи. увеличение просмотров этой статьи на 1*/
insert into authors (username, email, is_active) values 
('Семен', 'semen@gmail.com', true)
returning id;

insert into posts (author_id, category_id, body, title, views, published) values 
(4, 3, 'изучаем замыкания и декораторы', 'замыкания и декораторы', 210, true)
returning id;

update posts  set views = views + 1
where id = 9
returning id, title, views;
/* Удаление другой статьи*/
delete from posts 
where id = 8
returning id, title;
/* Задание 4 Вывод уникальных пар*/
select distinct author_id, category_id
from posts
order by author_id, category_id;
/* Задание 5 Вcтавка нового автора или обновление имени при совпадении email*/
alter table authors add constraint authors_email_unique unique(email);

INSERT INTO authors (username, email) VALUES 
('Семеныч', 'semen@gmail.com')
ON CONFLICT (email) 
DO UPDATE SET username = EXCLUDED.username 
RETURNING id, username;
/*ON CONFLICT (email) перехватывает ошибку дубликата
DO UPDATE SET username = EXCLUDED.username вместо вставки новой строки обновляет существующую запись
RETURNING id, username; виртуальная строка с новыми данными*/ 
/* Задание 6 Вспомогательный запрос.Добавляем неопубликованную статью  */
insert into posts (author_id, category_id, body, title, views, published) values 
(4, 2, 'модули, импорты и окружения', 'модуль', 210, false);
/*Задание 6 Выборка опубликованных  статей  с > 100 просмотрами или неопубликованных статей без категории*/
select title, published, views, category_id
from posts
where (published = true and views > 100) or (published = false and category_id is null );
/*Условия соединяются операторами, и их порядок применения неочевиден. AND связывает условия крепче, чем OR. Без скобок a OR b AND c читается как a OR (b AND c), а не как (a OR b) AND c.
Ошибка не падает с исключением. Запрос выполняется успешно, просто возвращает не то. Такие баги живут в проде месяцами: список «популярное» просто немного неправильный.
*/

