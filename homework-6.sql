select *
from posts;

select *
from categories;


insert into categories(name)
values 
('Психология'),
('Логика');


insert into posts(author_id, category_id, title, body, views, published)
values 
(1, 3, 'Практика', 'Посты о практике на языке Python', 1000, true ),
(2, 4, 'Практическая нейропсихология', 'Пост о нейропсихологии', 666, true ),
(3, 4, 'Психология', 'Нет поста лучше по психологии', 98, true ),
(1, 1, 'Теория', 'Много постов теории о Базе данных', 100, true ),
(2, 5, 'Логика', 'Много постов по логике', 179, true );




select id, title, to_tsvector('russian', body) as vector
from posts 
where to_tsvector('russian', body) @@
plainto_tsquery('russian', 'постов');

select id, body
from posts 
where body ilike'%посты%';
/**Нет морфологии**  Ищет только ту форму, что ввели.
 **Нет ранжирования**  Результаты приходят «как есть», нельзя отсортировать по релевантности. 
| **Нет индекса для ускорения** */

/*вернёт ОДНУ строку (ту, где написано «посты»)*/




select id, title, body, ts_rank(to_tsvector('russian', title || ' ' || body ), 
plainto_tsquery('russian', ' математика'))  as rank
from posts
where to_tsvector('russian', title || ' ' || body ) @@ 
plainto_tsquery('russian', 'математика')
order by rank desc
limit 3;


select id, title, body, ts_rank_cd(to_tsvector('russian', title || ' ' || body ), 
plainto_tsquery('russian', ' математика'))  as rank
from posts
where to_tsvector('russian', title || ' ' || body ) @@ 
plainto_tsquery('russian', 'математика')
order by rank Desc;


select id, title, body, ts_headline('russian', body,  
to_tsquery('russian', ' математика'), 'StartSel=<mark>,StopSel=</mark>') as snippet 
from posts
where to_tsvector('russian', title || ' ' || body ) @@ 
to_tsquery('russian', 'математика');

explain select id, title, body from posts where body ilike '%поиска%';
/*Seq Scan on posts  (cost=0.00..11.88 rows=1 width=454)   Filter: (body ~~* '%поиска%'::text)*/

explain analyze select id, title, body from posts where body ilike '%поиска%';

/*Seq Scan on posts  (cost=0.00..11.88 rows=1 width=454) (actual time=0.073..0.075 rows=0 loops=1)  
 * Rows Removed by Filter: 18 Planning Time: 0.141 ms Execution Time: 0.232 ms*/

ALTER TABLE posts
ADD COLUMN search_vector tsvector
GENERATED ALWAYS AS (to_tsvector('russian', title || ' ' || body)) STORED;


INSERT INTO posts (author_id, category_id, title, body)
select 1, 1, 'Сгенерированный пост ' || g,
CASE WHEN g % 10 = 0 THEN
'Текст про программирование в целом. Отдельно упомянут django. Номер ' || g || '.'
ELSE
'Текст про программирование в целом, без фреймворков. Номер ' || g || '.'
END
FROM generate_series(1, 1000) AS g;

EXPLAIN (ANALYZE)
SELECT id FROM posts
WHERE search_vector @@ plainto_tsquery('russian', 'django');
/*Seq Scan on posts  (cost=0.00..65.59 rows=5 width=4) 
 * (actual time=0.022..0.305 rows=100 loops=1)*/

create index posts_search_idx on posts using GIN (search_vector);

EXPLAIN (ANALYZE)
SELECT id FROM posts
WHERE search_vector @@ plainto_tsquery('russian', 'django');
/*EXPLAIN (ANALYZE)
SELECT id FROM posts
WHERE search_vector @@ plainto_tsquery('russian', 'django');

*До создания индекса использовался Seq Scan база читала всю таблицупострочно
*Bitmap Index Scan база находит нужные по индексу*/

select id, title, body
from posts 
where to_tsvector('russian',coalesce ( title, '') || ' ' || coalesce (body, '') ) @@ 
websearch_to_tsquery('russian', 'посты -логика');
/*найдет все посты но уберет те где упоминается логика*/

select id, title, body
from posts 
where to_tsvector('russian',coalesce ( title, '') || ' ' || coalesce (body, '') ) @@ 
websearch_to_tsquery('russian', 'психология OR теория');
/*найдет все посты, где есть слово "психология" или слово "теория" */


select id, title, body
from posts 
where to_tsvector('russian',coalesce ( title, '') || ' ' || coalesce (body, '') ) @@ 
websearch_to_tsquery('russian', 'физика связана');
/*найдет только те посты, где слова идут строго друг за другом */

select id, title, body
from posts 
where to_tsvector('russian',coalesce ( title, '') || ' ' || coalesce (body, '') ) @@ 
websearch_to_tsquery('russian', 'посты (практика OR теория) -нейропсихология');
/*комбинированный поиск */

ALTER DATABASE blog SET default_text_search_config = 'russian';

show default_text_search_config;

/*pg_catalog.russian 
 * установка default_text_search_config = 'russian'нужна для того, чтобы не прописывать конфиг вручную
 * 'russian' в каждом вызове to_tsvector to_tsquery 
 * и чтобы конфигурация поиска совпадала с индексом */





alter table posts add column  metadata jsonb;

update posts p 
set metadata = '{"важность": "первая", "цвет": "зеленый"}'
where id = 1;


select metadata -> 'важность' as priority_json, 
 metadata ->> 'важность' as priority_text
 from posts 
 where id = 1;
