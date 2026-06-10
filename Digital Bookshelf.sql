
mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| digitalbookshelf   |
| employee           |
| employes           |
| expense_tracker    |
| information_schema |
| mydatabase         |
| mysql              |
| performance_schema |
| studentdb          |
| sys                |
+--------------------+
10 rows in set (0.00 sec)

mysql> use Digital Bookshelf;
ERROR 1049 (42000): Unknown database 'digital'
mysql> use DigitalBookshelf;
Database changed
mysql> CREATE TABLE DigitalBookshelf (
    -> Book_ID INT PRIMARY KEY,
    -> Tiltle VARCHAR(100) UNIQUE KEY,
    -> Author VARCHAR(100),
    -> Status VARCHAR(20),
    -> Issued_Date DATE);
Query OK, 0 rows affected (0.06 sec)

mysql> INSERT INTO DigitalBookshelf (Book_ID, Tiltle, Author, Status, Issued_Date) VALUES (1, 'The Alchemist', 'Paulo Coelho', 'Reading', '2025-01-10'),(2, 'Atomic Habits', 'James Clear', 'Finished', '2025-02-15'),(3, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Reading', '2025-03-05'),(4, 'Think and Grow Rich', 'Napoleon Hill', 'Finished', '2025-01-20'),(5, 'The Power of Habit', 'Charles Duhigg', 'Reading', '2025-04-12'),(6, 'Ikigai', 'Hector Garcia', 'Finished', '2025-02-28'),(7, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Reading', '2025-05-01'),(8, 'The Psychology of Money', 'Morgan Housel', 'Finished', '2025-03-18'),(9, 'Deep Work', 'Cal Newport', 'Reading', '2025-04-25'),(10, 'Do Epic Shit', 'Ankur Warikoo', 'Finished', '2025-05-10');
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM DigitalBookshelf;
+---------+-------------------------+--------------------+----------+-------------+
| Book_ID | Tiltle                  | Author             | Status   | Issued_Date |
+---------+-------------------------+--------------------+----------+-------------+
|       1 | The Alchemist           | Paulo Coelho       | Reading  | 2025-01-10  |
|       2 | Atomic Habits           | James Clear        | Finished | 2025-02-15  |
|       3 | Wings of Fire           | A.P.J. Abdul Kalam | Reading  | 2025-03-05  |
|       4 | Think and Grow Rich     | Napoleon Hill      | Finished | 2025-01-20  |
|       5 | The Power of Habit      | Charles Duhigg     | Reading  | 2025-04-12  |
|       6 | Ikigai                  | Hector Garcia      | Finished | 2025-02-28  |
|       7 | Rich Dad Poor Dad       | Robert Kiyosaki    | Reading  | 2025-05-01  |
|       8 | The Psychology of Money | Morgan Housel      | Finished | 2025-03-18  |
|       9 | Deep Work               | Cal Newport        | Reading  | 2025-04-25  |
|      10 | Do Epic Shit            | Ankur Warikoo      | Finished | 2025-05-10  |
+---------+-------------------------+--------------------+----------+-------------+
10 rows in set (0.00 sec)

mysql> SELECT * FROM DigitalBookshelf
    -> WHERE Author = 'Paulo Coelho';
+---------+---------------+--------------+---------+-------------+
| Book_ID | Tiltle        | Author       | Status  | Issued_Date |
+---------+---------------+--------------+---------+-------------+
|       1 | The Alchemist | Paulo Coelho | Reading | 2025-01-10  |
+---------+---------------+--------------+---------+-------------+
1 row in set (0.00 sec)

mysql> SELECT * FROM DigitalBookshelf
    -> WHERE Author = 'James Clear';
+---------+---------------+-------------+----------+-------------+
| Book_ID | Tiltle        | Author      | Status   | Issued_Date |
+---------+---------------+-------------+----------+-------------+
|       2 | Atomic Habits | James Clear | Finished | 2025-02-15  |
+---------+---------------+-------------+----------+-------------+
1 row in set (0.00 sec)

mysql> UPDATE DigitalBookshelf
    -> SET Status = 'Finished'
    -> WHERE Book_ID = 1;
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE DigitalBookshelf
    -> SET Status = 'Finished'
    -> WHERE Status = 'Reading';
Query OK, 4 rows affected (0.01 sec)
Rows matched: 4  Changed: 4  Warnings: 0

mysql> DELETE FROM DigitalBookshelf
    -> WHERE Tiltle = 'Deep Work';
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM DigitalBookshelf;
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
+---------+----------------
