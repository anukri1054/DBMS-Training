mysql> Show databases;
+--------------------+
| Database           |
+--------------------+
| employee           |
| expense_tracker    |
| information_schema |
| mydatabase         |
| mysql              |
| performance_schema |
| studentdb          |
| sys                |
+--------------------+
8 rows in set (0.01 sec)


mysql> Create Database Employes;
Query OK, 1 row affected (0.01 sec)

mysql> use Employes;
Database changed


mysql> Create Table Employes (E_ID INT(10) PRIMARY KEY,
    -> E_Name VARCHAR(50),
    -> Salary INT(10),
    -> Location VARCHAR(50),
    -> Department VARCHAR(50),
    -> UNIQUE (E_Name));
Query OK, 0 rows affected, 2 warnings (0.05 sec)

mysql> desc Employes;
+------------+-------------+------+-----+---------+-------+
| Field      | Type        | Null | Key | Default | Extra |
+------------+-------------+------+-----+---------+-------+
| E_ID       | int         | NO   | PRI | NULL    |       |
| E_Name     | varchar(50) | YES  | UNI | NULL    |       |
| Salary     | int         | YES  |     | NULL    |       |
| Location   | varchar(50) | YES  |     | NULL    |       |
| Department | varchar(50) | YES  |     | NULL    |       |
+------------+-------------+------+-----+---------+-------+
5 rows in set (0.00 sec)


mysql> INSERT INTO Employes (E_ID, E_Name, Salary, Location, Department)
    ->
    -> VALUES
    ->
    -> (101, 'Anu', 50000, 'Patna', 'HR'),
    ->
    -> (102, 'Rahul', 60000, 'Delhi', 'IT'),
    ->
    -> (103, 'Priya', 55000, 'Mumbai', 'Finance'),
    ->
    -> (104, 'Amit', 65000, 'Kolkata', 'Marketing'),
    ->
    -> (105, 'Sneha', 58000, 'Bangalore', 'HR'),
    ->
    -> (106, 'Rohan', 70000, 'Pune', 'IT'),
    ->
    -> (107, 'Neha', 62000, 'Chennai', 'Finance'),
    ->
    -> (108, 'Vikas', 75000, 'Hyderabad', 'Operations'),
    ->
    -> (109, 'Pooja', 68000, 'Jaipur', 'Marketing'),
    ->
    -> (110, 'Arjun', 80000, 'Ahmedabad', 'IT');
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> select * from Employes;
+------+--------+--------+-----------+------------+
| E_ID | E_Name | Salary | Location  | Department |
+------+--------+--------+-----------+------------+
|  101 | Anu    |  50000 | Patna     | HR         |
|  102 | Rahul  |  60000 | Delhi     | IT         |
|  103 | Priya  |  55000 | Mumbai    | Finance    |
|  104 | Amit   |  65000 | Kolkata   | Marketing  |
|  105 | Sneha  |  58000 | Bangalore | HR         |
|  106 | Rohan  |  70000 | Pune      | IT         |
|  107 | Neha   |  62000 | Chennai   | Finance    |
|  108 | Vikas  |  75000 | Hyderabad | Operations |
|  109 | Pooja  |  68000 | Jaipur    | Marketing  |
|  110 | Arjun  |  80000 | Ahmedabad | IT         |
+------+--------+--------+-----------+------------+
10 rows in set (0.00 sec)

mysql> UPDATE Employes
    -> SET Department = 'IT'
    -> WHERE Location = 'Pune';
Query OK, 0 rows affected (0.00 sec)
Rows matched: 1  Changed: 0  Warnings: 0

mysql> SELECT * FROM Employes;
+------+--------+--------+-----------+------------+
| E_ID | E_Name | Salary | Location  | Department |
+------+--------+--------+-----------+------------+
|  101 | Anu    |  50000 | Patna     | HR         |
|  102 | Rahul  |  60000 | Delhi     | IT         |
|  103 | Priya  |  55000 | Mumbai    | Finance    |
|  104 | Amit   |  65000 | Kolkata   | Marketing  |
|  105 | Sneha  |  58000 | Bangalore | HR         |
|  106 | Rohan  |  70000 | Pune      | IT         |
|  107 | Neha   |  62000 | Chennai   | Finance    |
|  108 | Vikas  |  75000 | Hyderabad | Operations |
|  109 | Pooja  |  68000 | Jaipur    | Marketing  |
|  110 | Arjun  |  80000 | Ahmedabad | IT         |
+------+--------+--------+-----------+------------+
10 rows in set (0.00 sec)

mysql> SELECT * FROM Employes WHERE Salary > 70000;
+------+--------+--------+-----------+------------+
| E_ID | E_Name | Salary | Location  | Department |
+------+--------+--------+-----------+------------+
|  108 | Vikas  |  75000 | Hyderabad | Operations |
|  110 | Arjun  |  80000 | Ahmedabad | IT         |
+------+--------+--------+-----------+------------+
2 rows in set (0.00 sec)

