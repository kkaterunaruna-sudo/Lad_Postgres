select  * from posts;
select  * from categories;
select * from authors;
/*1 задание*/
select p.title, p.views, c.name 
from posts as p
inner join authors as a on a.id = p.author_id
inner join categories as c on c.id = p.category_id 
ORDER BY views desc;

/*2 задание*/
select a.username ,
count(p.id) as count_posts,
count (*) as count_all
from authors as a
left join  posts as p on p.author_id = a.id
group by a.id, a.username;


/*3 задание*/
select c.id, c.name,
count(p.id) as posts_count,
round(avg(p.views)) as avg_views
from categories as c 
left join  posts as p on p.category_id = c.id
group by c.name, c.id;
/*4 задание*/
/*В запросе получилось 8 строк возвращает пересечение и хвосты с двух строн */
select p.title, a.username
from posts as p
full join authors as a on a.id = p.author_id ;

/*В запросе получилось 36  строк перемножает каждую строку с каждой */
select p.title, a.username
from posts as p
cross join authors as a ;
/*left join берет всех из левой таблицы + совпадения из правой Если пары нет -ставит Null */
select p.title, a.username
from posts as p
left join authors as a on a.id = p.author_id ;

/*right join берет всех из правой  таблицы + совпадения из левой Если пары нет -ставит Null */
select p.title, a.username
from authors as a
RIGHT join posts as p on p.author_id = a.id ;
/*5 задание*/
SELECT  COUNT(DISTINCT author_id) 
FROM posts as p
left join authors as a on a.id = p.author_id;

/*5 задание*/
select c.id, c.name,
count(p.id) as posts_count
from categories as c 
left join  posts as p on p.category_id = c.id
group by c.name, c.id
order by posts_count desc
limit 1;


create  database blog_v2;





