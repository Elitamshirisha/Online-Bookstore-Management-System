use onlinebookstore ;
    -- 1. Retrieve a list of all books from the "Fiction" category that are currently in stock. 
SELECT b.Book_id,b.Title,b.Price,b.Stock_Quantity,g.Genre_Name , p.Publisher_name
FROM Book b JOIN Genre g ON b.Genre_id = g.Genre_id  join  publisher p on p.Publisher_id = b.Publisher_id
WHERE g.Genre_Name = 'Fiction' AND b.Stock_Quantity > 0;

-- 2. List the details of all customers who have purchased at least five books in the last three months.
SELECT c.Customer_id, c.customer_Name, c.Email, SUM(oi.Quantity) AS books_bought
FROM Customer c JOIN Orders o ON c.Customer_id = o.Customer_id JOIN order_item oi ON o.Order_id = oi.Order_id
WHERE o.Order_Date >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH) GROUP BY c.Customer_id HAVING SUM(oi.Quantity) >= 5;

 -- 3. Find all orders placed in 'January 2024', including customer details, book titles, and total order value
select c.customer_id, c.customer_name, c.Email,  b.Title,  o.order_id ,  oi.Quantity,
oi.Price_At_Purchase , o.Total_Amount, o.Order_Date from  customer c inner join orders o on c.customer_id = o.customer_id 
inner join order_item oi ON o.Order_id = oi.Order_id  inner join Book b ON oi.Book_id = b.Book_id 
where month(o.order_date) =1 and year(o.order_date) = 2024;

 -- 4.Identify books with fewer than five copies left in stock and generate an alert for restocking.
SELECT b.Book_id, b.Title, b.Stock_Quantity, CONCAT('ALERT: Only ', b.Stock_Quantity, ' copies left for the book "',
b.Title, '". Restocking required!' ) AS Restock_Alert FROM Book b WHERE b.Stock_Quantity < 5 ORDER BY b.Stock_Quantity ASC;

-- 5.List the top five best-selling books of the year based on total sales revenue
SELECT b.Book_id, b.Title, SUM(oi.Quantity) AS Total_sales,
SUM(oi.Quantity * oi.Price_At_Purchase) AS Total_Revenue FROM Order_Item oi JOIN Orders o ON oi.Order_id = o.Order_id
JOIN  Book b ON oi.Book_id = b.Book_id WHERE  YEAR(o.Order_Date) = YEAR(CURDATE()) GROUP BY b.Book_id, b.Title ORDER BY Total_Revenue DESC LIMIT 5;


-- 6. Retrieve All Reviews for the Book "The Midnight Library"
SELECT c.Customer_Name, r.Rating, r.Comment, r.Review_Date, b.title FROM Review r  JOIN Customer c ON r.Customer_id = c.Customer_id 
JOIN Book b ON r.Book_id = b.Book_id WHERE b.Title = 'The Midnight Library' ORDER BY r.Review_Date DESC;


 -- 7.Identify the authors whose books have sold more than 1,000 copies in the last six months.
SELECT a.Author_id, a.Author_Name, SUM(oi.Quantity) AS Total_Copies_Sold FROM Author a JOIN Book_Author ba ON a.Author_id = ba.Author_id
JOIN Book b ON ba.Book_id = b.Book_id JOIN order_item oi ON b.Book_id = oi.Book_id JOIN Orders o ON oi.Order_id = o.Order_id
WHERE o.Status = 'Delivered' AND o.Order_Date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH) 
GROUP BY a.Author_id, a.Author_Name ORDER BY Total_Copies_Sold DESC;

 -- 8.Find all orders that include at least one book from the "Science & Technology" category.
SELECT DISTINCT o.Order_id, o.Order_Date, o.Customer_id FROM Orders o JOIN Order_item oi ON oi.Order_id = o.Order_id 
JOIN Book b ON b.Book_id = oi.Book_id JOIN Genre g ON g.Genre_id = b.Genre_id WHERE g.Genre_Name = 'Science & Technology';

select * from order_item where book_id= 21;

   -- 9. Generate a report showing the name, price, category, and stock level of each book
SELECT b.Book_id, b.Title AS Book_Name, b.Price, g.genre_Name, b.Stock_Quantity AS Stock_Level FROM Book b
JOIN  genre g  ON b.genre_id = g.genre_id ORDER BY g.genre_Name, b.Title;

  -- 10. Retrieve details of all pending orders, including the estimated delivery date and customer contact details.
SELECT o.Order_id,o.Order_Date,o.Status,c.Customer_Name, c.Email, c.Phone FROM Orders o
JOIN Customer c ON o.Customer_id = c.Customer_id WHERE o.Status = 'Pending' ORDER BY o.order_Date ASC;

-- 11. Identify customers who have spent more than ₹10,000 in the bookstore in the past year.
SELECT c.Customer_id, c.Customer_Name, c.Email, SUM(o.Total_Amount) AS Total_Spent FROM Customer c
JOIN Orders o ON c.Customer_id = o.Customer_id WHERE  o.Status = 'Delivered' AND o.Order_Date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
GROUP BY  c.Customer_id, c.Customer_Name, c.Email HAVING  SUM(o.Total_Amount) > 10000 ORDER BY Total_Spent DESC;

  -- 12. Find the total revenue generated from each book category, sorted from highest to lowest revenue.
SELECT g.Genre_id, g.Genre_Name,SUM(oi.Quantity * oi.Price_At_Purchase) AS revenue FROM order_item oi
JOIN Book b ON oi.Book_id = b.Book_id JOIN Genre g ON b.Genre_id = g.Genre_id JOIN Orders o ON oi.Order_id = o.Order_id
GROUP BY g.Genre_id ORDER BY revenue DESC;

  -- 13.List the details of books that have never been purchased since being added to the inventory.
SELECT b.Book_id, b.Title, b.Stock_Quantity FROM Book b
LEFT JOIN order_item oi ON b.Book_id = oi.Book_id WHERE oi.Book_id IS NULL;

 -- 14. Find the average rating of each book, considering only books with at least 10 reviews.
SELECT b.Book_id, b.Title , AVG(r.Rating) AS Average_Rating, COUNT(r.Review_id) AS Total_Reviews
FROM Book b JOIN Review r ON b.Book_id = r.Book_id GROUP BY b.Book_id,b.Title HAVING COUNT(r.Review_id) >= 10;


 -- 15.Retrieve the total number of books sold each month for the past 12 months.
SELECT DATE_FORMAT(o.Order_Date, '%Y-%m') AS Month, SUM(oi.Quantity) AS Total_Books_Sold
FROM Orders AS o INNER JOIN order_item AS oi ON o.Order_id = oi.Order_id WHERE o.Status = 'Delivered'
AND o.Order_Date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH) GROUP BY DATE_FORMAT(o.Order_Date, '%Y-%m') ORDER BY Month ASC;

 -- 16.Identify the customers who have placed more than three orders and have given at least one book review.
SELECT  c.Customer_id, c.Customer_Name, COUNT(o.Order_id) AS Total_Orders, COUNT(r.Review_id) AS Total_Reviews FROM Customer c
JOIN Orders o ON c.Customer_id = o.Customer_id JOIN Review r ON c.Customer_id = r.Customer_id
GROUP BY  c.Customer_id,  c.Customer_Name HAVING COUNT(o.Order_id) > 3 AND COUNT(r.Review_id) >= 1;  
 
 -- 17. Create a process to update stock levels automatically when an order is placed, ensuring real-time inventory management.
 DELIMITER //
CREATE TRIGGER update_stock_after_order
AFTER INSERT ON order_item FOR EACH ROW
BEGIN
    -- Reduce stock of the book
UPDATE Book SET Stock_Quantity = Stock_Quantity - NEW.Quantity WHERE Book_id = NEW.Book_id;
END //
DELIMITER ;
 
   -- 18.Generate a sales report showing the total number of books sold and total revenue for each author.
SELECT a.Author_id, a.Author_Name, SUM(oi.Quantity) AS total_units_sold, SUM(oi.Quantity * oi.Price_At_Purchase) AS total_revenue
FROM Author a JOIN Book_Author ba ON a.Author_id = ba.Author_id JOIN Book b ON ba.Book_id = b.Book_id JOIN order_item oi
ON b.Book_id = oi.Book_id JOIN Orders o ON oi.Order_id = o.Order_id GROUP BY a.Author_id ORDER BY total_revenue DESC;

-- 19.Implement a rule that prevents customers from placing orders if their previous payment is pending for more than 30 days.
DELIMITER //
CREATE TRIGGER prevent_order_due_payment
BEFORE INSERT ON Orders
FOR EACH ROW
BEGIN
    DECLARE pending_count INT;
    -- Check if the customer has pending payments older than 30 days
    SELECT COUNT(*) INTO pending_count FROM Orders WHERE Customer_id = NEW.Customer_id
	AND Status = 'Pending Payment' AND Order_Date <= DATE_SUB(CURDATE(), INTERVAL 30 DAY);
    -- If pending payment exists → block new order
    IF pending_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Order blocked: You have a pending payment older than 30 days.';
    END IF;
END // 
DELIMITER ;


 -- 20.Develop a process to bulk-update book prices, ensuring all changes within a batch are either successful or none are.
START TRANSACTION;
UPDATE Book SET Price = Price * 1.10 WHERE Genre_id = 1;   
UPDATE Book SET Price = Price * 0.90 WHERE Publisher_id = 3;
COMMIT;
 
 --  21.Create a view that displays each customer's name, order count, and total spending.
CREATE VIEW Customer_Order_Summary AS 
SELECT  c.Customer_id, c.Customer_Name, COUNT(o.Order_id) AS Order_Count, SUM(o.Total_Amount) AS Total_Spending
FROM Customer c LEFT JOIN Orders o ON c.Customer_id = o.Customer_id GROUP BY c.Customer_id, c.Customer_Name;
 
 SELECT * FROM Customer_Order_Summary;

 -- 22.Create a view that shows the total revenue generated per book category.
CREATE VIEW Category_Revenue AS
SELECT  g.Genre_id, g.Genre_Name, SUM(oi.Quantity * oi.Price_At_Purchase) AS Total_Revenue
FROM genre g JOIN Book b ON g.Genre_id = b.Genre_id JOIN order_item oi ON b.Book_id = oi.Book_id GROUP BY g.Genre_id, g.Genre_Name;

select * from Category_Revenue;

-- 23.Automate a daily process at midnight to generate a list of low-stock books and email it to the inventory manager.
SET GLOBAL event_scheduler = ON;

CREATE TABLE IF NOT EXISTS low_stock_report (
    report_date DATE, book_id INT, title VARCHAR(255), stock_quantity INT,
    PRIMARY KEY (report_date, book_id)
);

DELIMITER //
CREATE EVENT daily_low_stock_report
ON SCHEDULE EVERY 1 DAY
STARTS (CURRENT_DATE + INTERVAL 1 DAY)   
DO
BEGIN
    INSERT INTO low_stock_report (report_date, book_id, title, stock_quantity)
    SELECT CURDATE() AS report_date,
           b.Book_id, b.Title, b.Stock_Quantity FROM Book b WHERE b.Stock_Quantity < 10;   
END //
DELIMITER ;


INSERT INTO Book (Book_id, Title, Stock_Quantity) VALUES
(101, 'Intro to SQL', 25),
(102, 'Advanced MySQL', 8),   
(103, 'Python ', 4),  
(104, 'Java ', 50);

UPDATE Book SET Stock_Quantity = 3 WHERE Book_id = 103;
UPDATE Book SET Stock_Quantity = 7 WHERE Book_id = 102;

ALTER EVENT daily_low_stock_report
ON SCHEDULE EVERY 1 DAY
STARTS (CURRENT_DATE + INTERVAL 1 DAY);

SELECT @@event_scheduler;

ALTER EVENT daily_low_stock_report
ON SCHEDULE EVERY 1 MINUTE
STARTS CURRENT_TIMESTAMP;


--  24. Automate a monthly process to calculate the bookstore's total sales revenue and generate an executive summary report.
SET GLOBAL event_scheduler = ON;
CREATE TABLE IF NOT EXISTS monthly_sales_summary (
    summary_month VARCHAR(7),  total_orders INT, total_revenue DECIMAL(12,2),
    PRIMARY KEY (summary_month)
);

DELIMITER //
CREATE EVENT monthly_sales_report
ON SCHEDULE EVERY 1 MONTH
STARTS (DATE_FORMAT(CURRENT_DATE ,'%Y-%m-01') + INTERVAL 1 MONTH)
DO
BEGIN

    INSERT INTO monthly_sales_summary (summary_month, total_orders, total_revenue)
    SELECT DATE_FORMAT(CURRENT_DATE - INTERVAL 1 MONTH, '%Y-%m') AS summary_month,
           COUNT(order_id) AS total_orders,
           SUM(total_amount) AS total_revenue
    FROM  orders
    WHERE 
        order_date >= DATE_FORMAT(CURRENT_DATE - INTERVAL 1 MONTH, '%Y-%m-01') 
        AND order_date < DATE_FORMAT(CURRENT_DATE, '%Y-%m-01');
END //
DELIMITER ;

ALTER EVENT monthly_sales_report
ON SCHEDULE EVERY 1 MINUTE
STARTS CURRENT_TIMESTAMP;

SELECT * FROM monthly_sales_summary ORDER BY summary_month DESC;

-- 25. Ensure that a customer's total order value is updated correctly when they add or remove items from their cart before making a payment.
DELIMITER //
CREATE PROCEDURE Update_Order_Total(IN p_order_id INT)
BEGIN
    UPDATE Orders
    SET Total_Amount = (
        SELECT COALESCE(SUM(Quantity * Price), 0)
        FROM order_item
        WHERE Order_id = p_order_id
    )
    WHERE Order_id = p_order_id;
END //
DELIMITER ;

 -- insert 
CREATE TRIGGER trg_cart_item_insert
AFTER INSERT ON order_item
FOR EACH ROW
    CALL UpdateOrderTotal(NEW.Order_id);
    
  -- update
CREATE TRIGGER trg_cart_item_update
AFTER UPDATE ON order_item
FOR EACH ROW
    CALL Update_Order_Total(NEW.Order_id);

 -- delete
CREATE TRIGGER trg_cart_item_delete
AFTER DELETE ON order_item
FOR EACH ROW
    CALL Update_Order_Total(OLD.Order_id);

 -- 26. Prevent book inventory from becoming negative when multiple customers place orders simultaneously for the same book.
DELIMITER //

CREATE PROCEDURE Place_Order(
    IN p_book_id INT,
    IN p_quantity INT,
    OUT p_status VARCHAR(50)
)
BEGIN
    DECLARE current_stock INT;

    START TRANSACTION;

    SELECT Stock_Quantity INTO current_stock
    FROM Book
    WHERE Book_id = p_book_id
    FOR UPDATE;

    IF current_stock >= p_quantity THEN
        UPDATE Book
        SET Stock_Quantity = Stock_Quantity - p_quantity
        WHERE Book_id = p_book_id;

        SET p_status = 'Order Confirmed';
        COMMIT;
    ELSE
        SET p_status = 'Insufficient Stock';
        ROLLBACK;
    END IF;
END //

DELIMITER ;

SET @status = '';

CALL PlaceOrder(5, 2, @status);

SELECT @status AS Order_Status;

SELECT Book_id, Title, Stock_Quantity
FROM Book
WHERE Book_id = 5;

 -- 27. Ensure that payment details are recorded correctly before marking an order as "Shipped" to avoid incomplete or unpaid orders being processed.
DELIMITER //

CREATE TRIGGER trg_check_payment_before_shipping
BEFORE UPDATE ON Orders
FOR EACH ROW
BEGIN
    DECLARE payment_count INT;

    IF NEW.Status = 'Shipped' THEN
        SELECT COUNT(*) INTO payment_count
        FROM Payments
        WHERE Order_id = NEW.Order_id
          AND Status = 'Completed';

        IF payment_count = 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cannot mark as Shipped: Payment not completed';
        END IF;
    END IF;

END //

DELIMITER ;
INSERT INTO Payment (Order_id, Status)
VALUES (101, 'Completed');

UPDATE Orders SET Status = 'Shipped' WHERE Order_id = 101;
select * from orders  WHERE Order_id = 101;

 -- 28. Maintain a log of all changes made to book prices, including the old price, new price,
  -- the date of change, and the admin responsible for the update.
CREATE TABLE Price_Log (
    Log_id INT AUTO_INCREMENT PRIMARY KEY,
    Book_id INT, Old_Price DECIMAL(10,2),
    New_Price DECIMAL(10,2), Changed_By VARCHAR(100),
    Change_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
drop TABLE price_log;

ALTER TABLE Book
ADD COLUMN Changed_By VARCHAR(100);

DELIMITER //

CREATE TRIGGER trg_price_change_log
BEFORE UPDATE ON Book
FOR EACH ROW
BEGIN
    IF OLD.Price <> NEW.Price THEN
        INSERT INTO Price_Log (Book_id, Old_Price, New_Price, Changed_By)
        VALUES (OLD.Book_id, OLD.Price, NEW.Price, NEW.Changed_By);
    END IF;
END //
DELIMITER ;

UPDATE Book
SET Price = 600, Changed_By = 'Admin1'
WHERE Book_id = 7;

select * from book where book_id = 7;

 -- 29. Automatically notify the bookstore manager if an order remains in "Pending" status for more than 48 hours.
 
 CREATE TABLE Notifications (
    Notify_id INT AUTO_INCREMENT PRIMARY KEY,
    Order_id INT,
    Message VARCHAR(255),
    Created_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SET GLOBAL event_scheduler = ON;

CREATE EVENT ev_pending_orders_notification
ON SCHEDULE EVERY 1 HOUR
DO
    INSERT INTO Notifications (Order_id, Message)
    SELECT Order_id, 'Order pending for more than 48 hours'
    FROM Orders
    WHERE Status = 'Pending'
	AND Order_Date <= NOW() - INTERVAL 48 HOUR;
    
    SELECT * FROM Notifications;

ALTER EVENT ev_pending_order_alert
ON SCHEDULE EVERY 1 MINUTE;
