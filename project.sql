CREATE DATABASE OnlineBookStore;

DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
      Book_ID SERIAL PRIMARY KEY,
	  Title VARCHAR(100),
	  Author VARCHAR(100),
	  Genre VARCHAR(50),
	  Published_Year INT,
	  Price NUMERIC(10,2),
	  Stock INT
);

DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
     Order_ID SERIAL PRIMARY KEY,
	 Customer_ID INT REFERENCES Customers(Customer_ID),
	 Book_ID INT REFERENCEs Books(Book_ID),
	 Order_Date DATE,
	 Quantity INT,
	 Total_Amount NUMERIC(10,2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--1) Retrieve all books in the "Fiction" genre:

SELECT * FROM Books
WHERE genre='Fiction';

--2) Find books published after the year 1950:

SELECT * FROM Books
WHERE published_year>1950;

--3) list all the customer from the candana:

SELECT * FROM Customers
WHERE Country='Canada';

--4) show order placed in november 2023:

SELECT * FROM Orders
WHERE order_date='November 2023';

--5)retrieve the total stock of book available:

SELECT SUM(stock) AS total_stock 
FROM Books;

--6) find the detail of most expensive book:

SELECT * FROM Books
ORDER BY price DESC
LIMIT 1;

--7) show all customer who ordered more than 1 quantity of a book:

SELECT * FROM Orders
WHERE quantity>1;

--8) retrieve all order where total amount exceed $20:

SELECT * FROM Orders
WHERE total_amount>20;

--9) list all genre available in the book table:

SELECT DISTINCT genre FROM Books;

--10) find the books with the lowest stock:

SELECT * FROM Books
ORDER BY stock
LIMIT 1;

--11) calculate total revenue generated from all orders:

SELECT SUM(total_amount) AS revenue
FROM Orders;


--Advance Questions:
--1) retrieve total no. of book sold for each genre:

SELECT * FROM ORDERS;

SELECT b.Genre, SUM(o.Quantity) AS Total_Books_sold
FROM Orders o
JOIN Books b ON o.book_id = b.book_id
GROUP BY b.Genre;

--2) find the average price of book in the "Fantasy" genre:

SELECT AVG(price) AS Average_Price
FROM Books
WHERE genre='Fantasy';

--3) list customer who have placed at least 2 order:

SELECT o.customer_id, c.name, COUNT(o.Order_id) AS ORDER_COUNT
FROM Orders o
JOIN Customers c ON o.customer_id=c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(Order_id) >=2;

--4) find the most frquenlty ordered book:

SELECT o.book_id, b.title, COUNT(o.Order_id) AS ORDER_COUNT
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY o.book_id, b.title
ORDER BY ORDER_COUNT DESC LIMIT 1;

--5) show the top 3 most expensive book of 'fantasy' genre:

SELECT * FROM Books
WHERE genre='Fantasy'
ORDER BY price DESC LIMIT 3;

--6) retrive the total qunatity of book sold by each author:

SELECT b.Author, SUM(o.Quantity) AS TOTAL_SOLD_BOOK_BY_AUTHOR
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY b.Author;

--7) list cities where customer who spend over $30 are located:

SELECT DISTINCT c.city, total_amount
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
WHERE o.total_amount > 30;


-- 8) Find the customer who spent the most on orders:

SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_Spent
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spent Desc LIMIT 1;


--9) Calculate the stock remaining after fulfilling all orders:

SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,  
	b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id;





