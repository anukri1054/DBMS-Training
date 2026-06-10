mysql> use DigitalBookshelf;
Database changed
mysql> Select * from DigitalBookshelf;
+---------+-------------------------+--------------------+----------+-------------+
| Book_ID | Tiltle                  | Author             | Status   | Issued_Date |
+---------+-------------------------+--------------------+----------+-------------+
|       1 | The Alchemist           | Paulo Coelho       | Finished | 2025-01-10  |
|       2 | Atomic Habits           | James Clear        | Finished | 2025-02-15  |
|       3 | Wings of Fire           | A.P.J. Abdul Kalam | Finished | 2025-03-05  |
|       4 | Think and Grow Rich     | Napoleon Hill      | Finished | 2025-01-20  |
|       5 | The Power of Habit      | Charles Duhigg     | Finished | 2025-04-12  |
|       6 | Ikigai                  | Hector Garcia      | Finished | 2025-02-28  |
|       7 | Rich Dad Poor Dad       | Robert Kiyosaki    | Finished | 2025-05-01  |
|       8 | The Psychology of Money | Morgan Housel      | Finished | 2025-03-18  |
|      10 | Do Epic Shit            | Ankur Warikoo      | Finished | 2025-05-10  |
+---------+-------------------------+--------------------+----------+-------------+
9 rows in set (0.00 sec)

mysql> CREATE TABLE Customer (
    ->     Customer_ID INT PRIMARY KEY,
    ->     Customer_Name VARCHAR(100),
    ->     Phone_No VARCHAR(15),
    ->     Book_Name VARCHAR(100),
    ->     Book_ID INT,
    ->     FOREIGN KEY (Book_ID) REFERENCES DigitalBookshelf(Book_ID)
    -> );
Query OK, 0 rows affected (0.08 sec)

mysql> INSERT INTO Customer
    -> (Customer_ID, Customer_Name, Phone_No, Book_Name, Book_ID)
    -> VALUES
    -> (101, 'Anushka', '9876543210', 'The Alchemist', 1),
    -> (102, 'Rahul', '9876543211', 'Atomic Habits', 2),
    -> (103, 'Priya', '9876543212', 'Wings of Fire', 3),
    -> (104, 'Amit', '9876543213', 'Think and Grow Rich', 4),
    -> (105, 'Sneha', '9876543214', 'The Power of Habit', 5),
    -> (106, 'Rohan', '9876543215', 'Ikigai', 6),
    -> (107, 'Neha', '9876543216', 'Rich Dad Poor Dad', 7),
    -> (108, 'Vikas', '9876543217', 'The Psychology of Money', 8),
    -> (109, 'Pooja', '9876543218', 'Do Epic Shit', 10);
Query OK, 9 rows affected (0.01 sec)
Records: 9  Duplicates: 0  Warnings: 0

mysql> select * from Customer;
+-------------+---------------+------------+-------------------------+---------+
| Customer_ID | Customer_Name | Phone_No   | Book_Name               | Book_ID |
+-------------+---------------+------------+-------------------------+---------+
|         101 | Anushka       | 9876543210 | The Alchemist           |       1 |
|         102 | Rahul         | 9876543211 | Atomic Habits           |       2 |
|         103 | Priya         | 9876543212 | Wings of Fire           |       3 |
|         104 | Amit          | 9876543213 | Think and Grow Rich     |       4 |
|         105 | Sneha         | 9876543214 | The Power of Habit      |       5 |
|         106 | Rohan         | 9876543215 | Ikigai                  |       6 |
|         107 | Neha          | 9876543216 | Rich Dad Poor Dad       |       7 |
|         108 | Vikas         | 9876543217 | The Psychology of Money |       8 |
|         109 | Pooja         | 9876543218 | Do Epic Shit            |      10 |
+-------------+---------------+------------+-------------------------+---------+
9 rows in set (0.00 sec)

mysql> SELECT C.Customer_ID,
    ->        C.Customer_Name,
    ->        C.Phone_No,
    ->        B.Tiltle,
    ->        B.Author
    -> FROM Customer C
    -> INNER JOIN DigitalBookshelf B
    -> ON C.Book_ID = B.Book_ID;
+-------------+---------------+------------+-------------------------+--------------------+
| Customer_ID | Customer_Name | Phone_No   | Tiltle                  | Author             |
+-------------+---------------+------------+-------------------------+--------------------+
|         101 | Anushka       | 9876543210 | The Alchemist           | Paulo Coelho       |
|         102 | Rahul         | 9876543211 | Atomic Habits           | James Clear        |
|         103 | Priya         | 9876543212 | Wings of Fire           | A.P.J. Abdul Kalam |
|         104 | Amit          | 9876543213 | Think and Grow Rich     | Napoleon Hill      |
|         105 | Sneha         | 9876543214 | The Power of Habit      | Charles Duhigg     |
|         106 | Rohan         | 9876543215 | Ikigai                  | Hector Garcia      |
|         107 | Neha          | 9876543216 | Rich Dad Poor Dad       | Robert Kiyosaki    |
|         108 | Vikas         | 9876543217 | The Psychology of Money | Morgan Housel      |
|         109 | Pooja         | 9876543218 | Do Epic Shit            | Ankur Warikoo      |
+-------------+---------------+------------+-------------------------+--------------------+
9 rows in set (0.00 sec)

mysql> SELECT C.Customer_ID,
    ->        C.Customer_Name,
    ->        C.Phone_No,
    ->        B.Tiltle,
    ->        B.Author
    -> FROM Customer C
    -> LEFT OUTER JOIN DigitalBookshelf B
    -> ON C.Book_ID = B.Book_ID;
+-------------+---------------+------------+-------------------------+--------------------+
| Customer_ID | Customer_Name | Phone_No   | Tiltle                  | Author             |
+-------------+---------------+------------+-------------------------+--------------------+
|         101 | Anushka       | 9876543210 | The Alchemist           | Paulo Coelho       |
|         102 | Rahul         | 9876543211 | Atomic Habits           | James Clear        |
|         103 | Priya         | 9876543212 | Wings of Fire           | A.P.J. Abdul Kalam |
|         104 | Amit          | 9876543213 | Think and Grow Rich     | Napoleon Hill      |
|         105 | Sneha         | 9876543214 | The Power of Habit      | Charles Duhigg     |
|         106 | Rohan         | 9876543215 | Ikigai                  | Hector Garcia      |
|         107 | Neha          | 9876543216 | Rich Dad Poor Dad       | Robert Kiyosaki    |
|         108 | Vikas         | 9876543217 | The Psychology of Money | Morgan Housel      |
|         109 | Pooja         | 9876543218 | Do Epic Shit            | Ankur Warikoo      |
+-------------+---------------+------------+-------------------------+--------------------+
9 rows in set (0.00 sec)

mysql> SELECT C.Customer_ID,
    ->        C.Customer_Name,
    ->        C.Phone_No,
    ->        B.Book_ID,
    ->        B.Tiltle
    -> FROM Customer C
    -> RIGHT OUTER JOIN DigitalBookshelf B
    -> ON C.Book_ID = B.Book_ID;
+-------------+---------------+------------+---------+-------------------------+
| Customer_ID | Customer_Name | Phone_No   | Book_ID | Tiltle                  |
+-------------+---------------+------------+---------+-------------------------+
|         102 | Rahul         | 9876543211 |       2 | Atomic Habits           |
|         109 | Pooja         | 9876543218 |      10 | Do Epic Shit            |
|         106 | Rohan         | 9876543215 |       6 | Ikigai                  |
|         107 | Neha          | 9876543216 |       7 | Rich Dad Poor Dad       |
|         101 | Anushka       | 9876543210 |       1 | The Alchemist           |
|         105 | Sneha         | 9876543214 |       5 | The Power of Habit      |
|         108 | Vikas         | 9876543217 |       8 | The Psychology of Money |
|         104 | Amit          | 9876543213 |       4 | Think and Grow Rich     |
|         103 | Priya         | 9876543212 |       3 | Wings of Fire           |
+-------------+---------------+------------+---------+-------------------------+
9 rows in set (0.00 sec)

mysql> SELECT C.Customer_ID,
    ->        C.Customer_Name,
    ->        B.Tiltle
    -> FROM Customer C
    -> LEFT JOIN DigitalBookshelf B
    -> ON C.Book_ID = B.Book_ID
    ->
    -> UNION
    ->
    -> SELECT C.Customer_ID,
    ->        C.Customer_Name,
    ->        B.Tiltle
    -> FROM Customer C
    -> RIGHT JOIN DigitalBookshelf B
    -> ON C.Book_ID = B.Book_ID;
+-------------+---------------+-------------------------+
| Customer_ID | Customer_Name | Tiltle                  |
+-------------+---------------+-------------------------+
|         101 | Anushka       | The Alchemist           |
|         102 | Rahul         | Atomic Habits           |
|         103 | Priya         | Wings of Fire           |
|         104 | Amit          | Think and Grow Rich     |
|         105 | Sneha         | The Power of Habit      |
|         106 | Rohan         | Ikigai                  |
|         107 | Neha          | Rich Dad Poor Dad       |
|         108 | Vikas         | The Psychology of Money |
|         109 | Pooja         | Do Epic Shit            |
+-------------+---------------+-------------------------+
9 rows in set (0.01 sec)
