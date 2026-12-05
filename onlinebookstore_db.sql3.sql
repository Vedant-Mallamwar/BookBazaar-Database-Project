use onlinebookstore_db;
show tables;
# 1. retrieve all books in the fiction genre
select *from books where genre = 'fiction';

# 2. find books published after the year 1950.
select * from books where published_year > 1950;

# 3. list all customers from canada.
select * from customers where country = 'canada';

# 4. show orders placed in november 2023.
select * from orders where order_date between '2023-11-01' and '2023-11-30';

# 5. retrieve the total stock of books available.
select sum(stock) from books;

# 6. find the details of the most expensive book.
select * from books order by price desc limit 1;

# 7. show all customers who ordered more than 1 quantity of a book.
select distinct customers.* from customers join orders 
on customers.customer_id = orders.customer_id join order_details 
on orders.order_id = order_details.order_id
 where order_details.quantity > 1;
 
 # 8. retrieve all orders where the total amount exceeds $20.
 select * from orders where total_amount > 20;
 
 # 9. list all distinct genres in the bookstore.
 select distinct genre from books;
 
 # 10. find the book with the lowest stock available.
 select * from books order by stock limit 1;
 
 # 11. calculate the total revenue from all orders.
 select sum(total_amount) from orders;
 
 # 12. retrieve the total number of books sold for each genre.
 select books.genre, sum(order_details.quantity) from books join order_details 
 on books.book_id = order_details.book_id group by books.genre;
 
 # 13. find the average price of books in the “fantasy” genre.
 select avg(price) from books where genre = 'fantasy';
 
 # 14. list customers who have placed at least 2 orders.
 select customers.name, count(orders.order_id) from customers join orders 
 on customers.customer_id = orders.customer_id group by customers.customer_id, 
 customers.name having count(orders.order_id) >= 2;
 
 # 15. find the most frequently ordered book.
 select books.title, sum(order_details.quantity) from books
 join order_details on books.book_id = order_details.book_id group by books.title 
 order by sum(order_details.quantity) desc limit 1;
 
 # 16. show the top 3 most expensive books of the “fantasy” genre.
 select * from books where genre = 'fantasy' order by price desc limit 3;
 
 # 17. retrieve the total quantity of books sold by each author.
 select books.author, sum(order_details.quantity) from books join order_details 
 on books.book_id = order_details.book_id group by books.author;
 
 # 18. list the cities of customers who spent over $30.
 select customers.city, sum(orders.total_amount) from customers 
 join orders on customers.customer_id = orders.customer_id 
 group by customers.city having sum(orders.total_amount) > 30;
 
 # 19. find the customer who spent the most on orders.
 select customers.name, sum(orders.total_amount) 
 from customers join orders on customers.customer_id = orders.customer_id
 group by customers.customer_id, customers.
 name order by sum(orders.total_amount) desc limit 1;
 
 # 20. calculate the stock remaining after fulfilling all orders.
select books.title, books.stock - ifnull(sum(order_details.quantity), 0) 
as remaining_stock
from books
left join order_details on books.book_id = order_details.book_id
group by books.book_id, books.title, books.stock;