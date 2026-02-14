show databases;
use mysql;
show tables;

CREATE DATABASE Onlinebookstore;
USE Onlinebookstore;
drop database Onlinebookstore;
--  Genre Table means category table  type of book like (history, love)
CREATE TABLE Genre (
    Genre_id INT AUTO_INCREMENT PRIMARY KEY,
    Genre_Name VARCHAR(100) NOT NULL,
    Description TEXT
);

 --  Publisher Table
CREATE TABLE Publisher (
    Publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    Publisher_Name VARCHAR(150) NOT NULL,
    Email VARCHAR(100),
    phone_number varchar(50),
    Address TEXT
);
 
  -- Create Book Table
CREATE TABLE Book ( 
    Book_id INT AUTO_INCREMENT PRIMARY KEY,
	Genre_id INT,
    Publisher_id INT,
    Title VARCHAR(200) NOT NULL,
    Price DECIMAL(10,2),
    Stock_Quantity INT DEFAULT 0,
    FOREIGN KEY (Genre_id) REFERENCES Genre(Genre_id),
    FOREIGN KEY (Publisher_id) REFERENCES Publisher(Publisher_id)
);

-- Create  Author Table
CREATE TABLE Author (
    Author_id INT AUTO_INCREMENT PRIMARY KEY,
    Author_Name VARCHAR(150) NOT NULL,
    Nationality VARCHAR(100)
);

-- Create Book_Author 
CREATE TABLE Book_Author (
    Book_id INT,
    Author_id INT,
    PRIMARY KEY (Book_id, Author_id),
    FOREIGN KEY (Book_id) REFERENCES Book(Book_id) ON DELETE CASCADE,
    FOREIGN KEY (Author_id) REFERENCES Author(Author_id) ON DELETE CASCADE
);

-- Create  Customer Table
CREATE TABLE Customer (
    Customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_Name VARCHAR(150) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    Address TEXT,
    Password VARCHAR(255),
    Date_Joined DATE DEFAULT (CURRENT_DATE)
);

-- Create  Order Table
CREATE TABLE Orders (
    Order_id INT AUTO_INCREMENT PRIMARY KEY,
    Customer_id INT,
    Order_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    Status ENUM('Pending','Processing','Shipped','Delivered','Cancelled') DEFAULT 'Pending',
    Total_Amount DECIMAL(10,2),
    FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id)
);

-- Create Payment Table
CREATE TABLE Payment (
    Payment_id INT AUTO_INCREMENT PRIMARY KEY,
    Order_id INT,
    Payment_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    Payment_Type ENUM('CreditCard','DebitCard','UPI','NetBanking'),
    Payment_Status ENUM('Pending','Success','Failed') DEFAULT 'Pending',
    FOREIGN KEY (Order_id) REFERENCES Orders(Order_id)
);

--  Create Order_items Table
CREATE TABLE order_item (
    Order_id INT,
    Book_id INT,
    Quantity INT,
    Price_At_Purchase DECIMAL(10,2),
    FOREIGN KEY (Order_id) REFERENCES Orders(Order_id),
    FOREIGN KEY (Book_id) REFERENCES Book(Book_id)
);

-- Create  Review Table
CREATE TABLE Review (
    Review_id INT AUTO_INCREMENT PRIMARY KEY,
    Customer_id INT,
    Book_id INT,
    Rating INT CHECK(Rating BETWEEN 1 AND 5),
    Comment TEXT,
    Review_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id),
    FOREIGN KEY (Book_id) REFERENCES Book(Book_id)
);

-- Create Promotion Table
CREATE TABLE Promotion (
    Promotion_id INT AUTO_INCREMENT PRIMARY KEY,
    Promotion_Name VARCHAR(150),
    Description TEXT,
    Discount_Percentage DECIMAL(5,2),
    Start_Date DATE,
    End_Date DATE,
    Book_id INT,
    FOREIGN KEY (Book_id) REFERENCES Book(Book_id)
);

-- Create Inventory_Log Table
CREATE TABLE Inventory_Log (
    Inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    Book_id INT,
    Change_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    Change_Type ENUM('Added','Sold','Returned','Adjusted'),
    Quantity_Changed INT,
    FOREIGN KEY (Book_id) REFERENCES Book(Book_id)
);


 --  Insert data into GENRE table 
INSERT INTO Genre (Genre_Name, Description) VALUES
('Science & Technology', 'Books related to scientific knowledge and discoveries'),
('Fiction', 'Narrative literary works based on imagination'),
('Science ', 'Books related to scientific knowledge and discoveries'),
('Technology', 'Books on modern technological trends and computing'),
('Education', 'Academic and learning materials'),
('Comics', 'Graphic novels and illustrated stories'),
('Romance', 'Love stories and romantic fiction'),
('Mystery', 'Detective and suspense novels'),
('Biography', 'Life stories of famous personalities'),
('Children', 'Books for kids and young readers'),
('Horror', 'Fiction involving fear, ghosts, or supernatural themes'),
('Thriller', 'Suspense and psychological thrillers'),
('Fantasy', 'Imaginative and magical worlds'),
('Science Fiction', 'Future technology and space-based fiction'),
('Self-Help', 'Motivational and personal development books'),
('Cookbook', 'Recipes and cooking guides'),
('History', 'Historical accounts and non-fiction'),
('Travel', 'Travel guides and adventures'),
('Philosophy', 'Books on life and wisdom'),
('Poetry', 'Collections of poems'),
('Health', 'Books about wellness and fitness');

--  Insert data into  PUBLISHER table
INSERT INTO Publisher (Publisher_Name, Email, phone_number, Address) VALUES
('Rupa Publications', 'info@rupapublications.com', '9143501111', 'New Delhi, India'),
('Penguin Random House India', 'support@penguin.co.in', '9244785600', 'Gurugram, Haryana, India'),
('HarperCollins India', 'contact@harpercollins.co.in', '8204044800', ' Uttar Pradesh, India'),
('Jaico Publishing House', 'info@jaicobooks.com', '9240312900', ' Mumbai, India'),
('Westland Books', 'info@westlandbooks.in', '8442024600', 'Chennai, Tamil Nadu, India'),
('Srishti Publishers & Distributors', 'info@srishtibooks.in', '1143003900', ' New Delhi, India'),
('Manjul Publishing House', 'support@manjulindia.com', '7552556205', ' Madhya Pradesh, India'),
('Aleph Book Company', 'info@alephbookcompany.com', '9123329100', ' New Delhi, India'),
('Niyogi Books', 'info@niyogibooks.com', '8143216400', ' New Delhi, India'),
('Speaking Tiger Books', 'contact@speakingtigerbooks.com', '9143112135', ' New Delhi, India'),
('Penguin Books', 'info@penguin.com', '9876543210', 'London, UK'),
('HarperCollins', 'contact@harper.com', '8765432109', 'New York, USA'),
('S Chand', 'support@schand.com', '9988776655', 'Delhi, India'),
('Scholastic', 'info@scholastic.com', '9123456780', 'New York, USA'),
('Hachette', 'info@hachette.com', '9345678123', 'Paris, France'),
('Bloomsbury', 'info@bloomsbury.com', '9998887776', 'London, UK'),
('Oxford University Press', 'info@oup.com', '9988776655', 'Oxford, UK'),
('Random House', 'contact@randomhouse.com', '9776655443', 'New York, USA'),
('Simon & Schuster', 'sales@simon.com', '9887766554', 'California, USA'),
('Pearson Education', 'help@pearson.com', '9112233445', 'London, UK');



--  Insert data into AUTHOR  table
INSERT INTO Author (Author_Name,  Nationality) VALUES
('J.K. Rowling','UK'),
('R.K. Narayan', 'India'),
('Sudha Murty', 'India'),
('Ravinder Singh','India'),
('Vikram Seth', 'India'),
('Aravind Adiga','India'),
('Devdutt Pattanaik','India'),
('Jhumpa Lahiri', 'India'),
('Khushwant Singh','India'),
('A.P.J. Abdul Kalam','India'),
('Rujuta Diwekar','India'),
('Dan Brown', 'USA'),
('R.S. Aggarwal', 'India'),
('Agatha Christie', 'UK'),
('Stephen King', 'USA'),
('Chetan Bhagat', 'India'),
('Walter Isaacson', 'USA'),
('Ruskin Bond', 'India'),
('Amish Tripathi','India'),
('Arundhati Roy','India');



--   Insert data into BOOK  table
INSERT INTO Book (Genre_id, Publisher_id, Title,  Price, Stock_Quantity ) VALUES
(1, 1, 'Harry Potter and the Sorcerer''s Stone', 499.00, 40),
(7, 2, 'The Da Vinci Code',  599.00, 30 ),
(4, 3, 'Quantitative Aptitude', 350.00, 60 ),
(6, 3, '2 States',  299.00, 50),
(7, 1, 'Murder on the Orient Express', 399.00, 20),
(10, 2, 'The Shining',  450.00, 25),
(9, 4, 'The Cat in the Hat',  250.00, 80),
(8, 5, 'Steve Jobs',  699.00, 15),
(2, 2, 'Astrophysics for People in a Hurry', 550.00, 30),
(9, 4, 'Diary of a Wimpy Kid',  299.00, 70),
(11, 6, 'The Alchemist', 399.00, 70),
(12, 7, '1984',  450.00, 35),
(13, 8, 'Elon Musk: Tesla, SpaceX, and the Quest for a Fantastic Future',  699.00, 40),
(14, 9, 'The Monk Who Sold His Ferrari',  499.00, 60),
(15, 10, 'Becoming', 650.00, 30),
(16, 6, 'Sapiens: A Brief History of Humankind',  599.00, 45),
(17, 8, 'The Subtle Art of Not Giving a F*ck', 550.00, 55),
(18, 9, 'Atomic Habits',  499.00, 80),
(19, 7, 'The Old Man and the Sea', 350.00, 65),
(20, 10, 'Hamlet',  299.00, 100),
(21, 11, 'The Midnight Library' ,  499.00, 200);

--   Insert data into BOOK_AUTHOR  table
INSERT INTO Book_Author (Book_id, Author_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 6),
(5, 4),
(6, 5),
(7, 9),
(8, 7),
(9, 8),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20);

--  Insert data into CUSTOMER table
INSERT INTO Customer (Customer_Name, Email, Phone, Address, Password , Date_Joined) VALUES
('Amit Sharma', 'amit@gmail.com', '9876543210', 'Delhi, India', 'pass123', '2024-01-05'),
('Shiva', 'shiva@gmail.com', '9856743211', 'London, UK', 'shiva123', '2025-02-07'),
('Rajesh Kumar', 'rajesh@gmail.com', '9741234567', 'Mumbai, India', 'raj123', '2024-08-10'),
('Babitha', 'babbi@gmail.com', '9856473210', 'New York, USA', 'babbi123', '2025-11-12'),
('John Doe', 'john@gmail.com', '9871236540', 'Sydney, Australia', 'john123', '2025-12-15'),
('Priya', 'priya@gmail.com', '9812345678', 'Kerala, India', 'priya123', '2024-01-18'),
('Raju', 'raju@gmail.com', '9898745632', 'Toronto, Canada', 'raju123', '2024-09-20'),
('Sajitha', 'saji@gmail.com', '9845321876', 'Chennai, India', 'saji123', '2025-09-22'),
('Ravi Singh', 'ravi@gmail.com', '9821346798', 'Jaipur, India', 'ravi123', '2025-04-25'),
('Laxmi', 'laxmi@gmail.com', '9832456719', 'California, USA', 'laxmi123', '2024-06-28'),
('Arjun', 'arjun@gmail.com', '9123456789', 'Bangalore, India', 'arjun123', '2025-02-02'),
('Manish', 'manish@gmail.com', '9345678123', 'Melbourne, Australia', 'manish123', '2024-02-05'),
('Santhosh', 'santhosh@gmail.com', '9988776655', 'Hyderabad, India', 'santhosh123', '2024-02-10'),
('Neha Gupta', 'neha@gmail.com', '9911223344', 'Delhi, India', 'neha123', '2024-07-15'),
('Harika', 'harika@gmail.com', '9090909090', 'Boston, USA', 'harika123', '2025-08-18'),
('Anjali Sharma', 'anjali@gmail.com', '9321654789', 'Mumbai, India', 'anjali123', '2025-12-20'),
('Vamsi', 'vamsi@gmail.com', '9000111222', 'New York, USA', 'vamsi123', '2024-06-25'),
('Manu', 'manu@gmail.com', '9777665544', 'Singapore', 'manu123', '2025-03-01'),
('Suresh Reddy', 'suresh@gmail.com', '9223344556', 'Hyderabad, India', 'reddy123', '2024-03-05'),
('Siri', 'siri@gmail.com', '9876765432', 'Mumbai, India', 'siri123', '2024-05-10');

--  Insert data into  ORDER table
INSERT INTO Orders (Customer_id, Status, Total_Amount , order_date) VALUES
(1, 'Delivered', 849.00, '2024-01-15 10:30:00'),
(2, 'Processing', 599.00, '2024-03-18 15:20:00'),
(3, 'Delivered', 3500.00, '2025-02-15 09:45:00'),
(4, 'Pending', 299.00, '2025-03-15 12:00:00'),
(5, 'Delivered', 450.00, '2024-09-09 14:10:00'),
(6, 'Delivered', 499.00, '2024-02-10 11:00:00'),
(7, 'Delivered', 699.00, '2025-10-19 16:25:00'),
(8, 'Delivered', 399.00, '2025-12-25 18:40:00'),
(9, 'Pending', 550.00, '2024-04-15 13:00:00'),
(10, 'Delivered', 299.00, '2025-11-13 09:50:00'),
(11, 'Delivered', 399.00, '2025-01-06 10:15:00'),
(12, 'Delivered', 450.00, '2025-12-15 08:45:00'),
(13, 'Delivered', 699.00, '2024-06-23 17:05:00'),
(14, 'Delivered', 499.00, '2024-07-07 15:30:00'),
(15, 'Delivered', 650.00, '2024-09-27 19:10:00'),
(16, 'Pending', 599.00, '2024-04-15 10:00:00'),
(17, 'Delivered', 550.00, '2024-07-28 14:20:00'),
(18, 'Processing', 499.00, '2024-05-13 13:45:00'),
(19, 'Delivered', 350.00, '2025-10-15 11:30:00'),
(20, 'Delivered', 299.00, '2025-02-02 09:10:00');

--  Insert data into ORDER_ITEM table
INSERT INTO order_item (Order_id, Book_id, Quantity, Price_At_Purchase) VALUES
(1, 1, 1,  499.00),
(2, 3, 5,  350.00),
(3, 2, 6,  599.00),
(3, 3, 1, 350.00),
(4, 4, 1,  299.00),
(5, 6, 2,  450.00),
(6, 1, 1,  499.00),
(7, 8, 9,  699.00),
(8, 5, 1,  399.00),
(9, 9, 10,  550.00),
(10, 10, 1, 299.00),
(11, 11, 2, 399.00),
(12, 12, 1, 450.00),
(13, 13, 4, 699.00),
(14, 14, 1, 499.00),
(15, 15, 7, 650.00),
(16, 16, 1, 599.00),
(17, 17, 8, 550.00),
(18, 18, 1, 499.00),
(19, 19, 10, 350.00),
(20, 20, 1, 299.00);

 --  Insert data into PAYMENT table
INSERT INTO Payment (Order_id, Payment_type, Payment_Status, Payment_Date) VALUES
(1, 'CreditCard', 'Success', '2025-01-05 10:15:00'),
(2, 'UPI', 'Pending', '2025-01-10 11:30:00'),
(3, 'NetBanking', 'Success', '2025-09-15 09:45:00'),
(4, 'CreditCard', 'Pending', '2024-08-18 14:10:00'),
(5, 'UPI', 'Success', '2024-11-22 13:00:00'),
(6, 'DebitCard', 'Success', '2024-02-01 10:45:00'),
(7, 'CreditCard', 'Success', '2025-06-05 09:30:00'),
(8, 'UPI', 'Success', '2025-07-10 16:25:00'),
(9, 'NetBanking', 'Pending', '2024-02-15 12:40:00'),
(10, 'CreditCard', 'Success', '2025-02-20 18:00:00'),
(11, 'CreditCard', 'Success', '2024-03-01 10:10:00'),
(12, 'UPI', 'Success', '2024-03-05 11:20:00'),
(13, 'DebitCard', 'Success', '2025-09-10 12:35:00'),
(14, 'CreditCard', 'Success', '2024-12-15 13:50:00'),
(15, 'UPI', 'Success', '2025-04-20 15:05:00'),
(16, 'NetBanking', 'Pending', '2024-11-25 17:15:00'),
(17, 'UPI', 'Success', '2024-03-28 09:00:00'),
(18, 'CreditCard', 'Success', '2025-04-01 08:45:00'),
(19, 'UPI', 'Success', '2024-04-05 11:30:00'),
(20, 'CreditCard', 'Success', '2025-09-10 13:15:00');



--   Insert data into REVIEW  table
INSERT INTO Review (Customer_id, Book_id, Rating, Comment , Review_Date) VALUES
(1, 1, 5, 'A magical journey!', '2025-01-15 10:30:00'),
(2, 2, 4, 'Very engaging and full of suspense.', '2024-09-20 12:15:00'),
(3, 3, 5, 'Helped me crack my exam!', '2025-07-25 09:45:00'),
(4, 4, 3, 'Simple but fun read.', '2025-02-05 11:10:00'),
(5, 6, 5, 'Terrifyingly brilliant!', '2024-02-10 14:00:00'),
(6, 7, 4, 'Great for kids!', '2024-03-15 15:25:00'),
(7, 8, 5, 'Truly inspiring biography.', '2024-06-20 10:00:00'),
(8, 9, 4, 'Explains complex science simply.', '2024-02-28 09:30:00'),
(9, 10, 5, 'So funny and relatable!', '2024-08-05 16:00:00'),
(10, 5, 4, 'A detective classic!', '2025-03-10 13:45:00'),
(11, 11, 5, 'Life-changing book!', '2025-12-15 12:30:00'),
(12, 12, 4, 'A chilling classic.', '2024-11-20 17:20:00'),
(13, 13, 5, 'Motivating biography.', '2024-03-25 08:50:00'),
(14, 14, 4, 'Very inspiring and spiritual.', '2024-07-28 19:10:00'),
(15, 15, 5, 'Powerful and emotional story.', '2024-09-01 10:10:00'),
(16, 16, 4, 'A deep dive into history.', '2025-07-05 11:55:00'),
(17, 17, 4, 'Straightforward and practical.', '2024-03-10 09:40:00'),
(18, 18, 5, 'Helped me form great habits.', '2025-04-15 14:25:00'),
(19, 19, 3, 'Short but impactful read.', '2024-04-20 16:35:00'),
(20, 20, 5, 'Timeless Shakespearean masterpiece.', '2024-12-25 18:00:00');

 --  Insert data into PROMOTION  table
INSERT INTO Promotion (Promotion_Name, Description, Discount_Percentage, Start_Date, End_Date, Book_id) VALUES
('New Year Sale', '20% off on all fiction books', 20.00, '2025-01-15', '2025-01-15', 1),
('Summer Reads', 'Discount on popular books', 15.00, '2024-04-01', '2025-04-15', 2),
('Exam Season Offer', '10% off on educational books', 10.00, '2025-03-24', '2025-03-15', 3),
('Horror Week', 'Special discounts on horror novels', 25.00, '2025-10-01', '2025-10-10', 6);

  --  Insert data into Inventory_Log table
INSERT INTO Inventory_Log (Book_id, Change_Type, Quantity_Changed , Change_Date) VALUES
(1, 'Added', 40, '2024-03-05 09:00:00'),
(2, 'Added', 30, '2025-01-10 11:30:00'),
(3, 'Added', 60, '2024-12-15 10:15:00'),
(4, 'Added', 50, '2024-09-20 14:00:00'),
(5, 'Added', 20, '2025-06-25 15:45:00'),
(1, 'Sold', 0,  '2025-02-02 12:00:00'),
(3, 'Sold', 2,  '2024-07-10 13:30:00'),
(2, 'Sold', 5,  '2025-02-20 09:15:00'),
(6, 'Added', 25, '2025-03-05 16:10:00'),
(9, 'Added', 30, '2024-03-20 11:20:00');


