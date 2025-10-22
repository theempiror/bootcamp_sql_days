use Bookstore;

-- Task: Join Authors and Books

select b.title as "Book Title", a.name as "Author Name", a.country as "Country"
from Books b
inner Join Authors a on b.author_id = a.author_id;


-- Task: Count Books per Author

select a.name as "Author Name", count( b.book_id) as "Book Count"
from Books b
inner Join Authors a on b.author_id = a.author_id
group by b.author_id;


-- Task: Find Authors with Multiple Books

select a.name as "Author Name", count( b.book_id) as "Book Count" 
from Books b
inner Join Authors a on b.author_id = a.author_id
group by b.author_id
having books > 1;


-- Task: Find the Oldest Book

select title as "Book Title", published_year as "Published Year"
from Books
order by published_year asc
limit 1;


-- Task: Average Publication Year

select round(avg(published_year), 1) as "Average Published Year"
from Books;


-- Task: Group by Country

select country, count(author_id) as "Authors Count"
from Authors
group by country;