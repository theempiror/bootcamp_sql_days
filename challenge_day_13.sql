use Bookstore;

-- 1st Task: 
insert into Authors
values (
    1, 'J.K. Rowling', 'UK'
),
(
    2, 'George R.R. Martin', 'USA'
),
(
    3, 'Haruki Murakami', 'Japan'
);


insert into Books ( title, published_year, author_id)
values (
    'Harry Potter and the Philosopher''s Stone', 1997, 1
),
(
    'A Game of Thrones', 1996, 2
),
(
    'Kafka on the Shore', 2002, 3
),
(
    'Norwegian Wood', 1987, 3
);

-- 2nd Task:
select * from Authors;
select * from Books;
select title from Books where published_year > 1990;
select Books.* from Books, Authors where Books.author_id = Authors.author_id and Authors.name = 'Haruki Murakami';


-- 3rd Task:

update Books set published_year = 1989 where title = 'Norwegian Wood';
update Authors set Country = 'United Kingdom' where name = 'J.K. Rowling';


-- 4th Task:
delete from Books where title = 'Kasfka on the Shore';
delete from Books where author_id in (
    select author_id from Authors a where a.name = 'George R.R. Martin'
);
delete from Authors where name = 'George R.R. Martin';