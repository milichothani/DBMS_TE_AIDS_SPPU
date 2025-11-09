mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| prac1              |
| prac2              |
| sakila             |
| sys                |
| world              |
+--------------------+
8 rows in set (0.00 sec)

mysql> USE PRAC2;
Database changed
mysql> CREATE TABLE customer (
    -> customer_no VARCHAR(20) PRIMARY KEY,
    -> F_name VARCHAR(20) NOT NULL,
    -> M_name VARCHAR(20),
    -> L_name VARCHAR(30) NOT NULL,
    -> Address VARCHAR(30),
    -> City VARCHAR(30),
    -> State VARCHAR(30),
    -> Occupation VARCHAR(40),
    -> Company_Name VARCHAR(30),
    -> Mobile_no VARCHAR(30) NOT NULL);
Query OK, 0 rows affected (0.03 sec)

mysql> DESC customer;
+--------------+-------------+------+-----+---------+-------+
| Field        | Type        | Null | Key | Default | Extra |
+--------------+-------------+------+-----+---------+-------+
| customer_no  | varchar(20) | NO   | PRI | NULL    |       |
| F_name       | varchar(20) | NO   |     | NULL    |       |
| M_name       | varchar(20) | YES  |     | NULL    |       |
| L_name       | varchar(30) | NO   |     | NULL    |       |
| Address      | varchar(30) | YES  |     | NULL    |       |
| City         | varchar(30) | YES  |     | NULL    |       |
| State        | varchar(30) | YES  |     | NULL    |       |
| Occupation   | varchar(40) | YES  |     | NULL    |       |
| Company_Name | varchar(30) | YES  |     | NULL    |       |
| Mobile_no    | varchar(30) | NO   |     | NULL    |       |
+--------------+-------------+------+-----+---------+-------+
10 rows in set (0.00 sec)

mysql> INSERT INTO customer (customer_no, F_name, M_name, L_name, Address, City, State, Occupation, Company_Name, Mobile_no) VALUES
    -> ('001', 'Mili', 'Vipul', 'Chothani', 'The address', 'Pune', 'Maharashtra', 'Engineer', 'Google', '9119843131'),
    -> ('002', 'Rudra', NULL, 'Chothani', 'NisargPride', 'Mumbai', 'Maharashtra', 'Student', 'Radcliff', '9765433297'),
    -> ('003', 'Alice', NULL, 'Brooke', 'Telco', 'Dwarka', 'Delhi', 'Doctor', 'AIIMS', '8765245689');
Query OK, 3 rows affected (0.01 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> DESC customer;
+--------------+-------------+------+-----+---------+-------+
| Field        | Type        | Null | Key | Default | Extra |
+--------------+-------------+------+-----+---------+-------+
| customer_no  | varchar(20) | NO   | PRI | NULL    |       |
| F_name       | varchar(20) | NO   |     | NULL    |       |
| M_name       | varchar(20) | YES  |     | NULL    |       |
| L_name       | varchar(30) | NO   |     | NULL    |       |
| Address      | varchar(30) | YES  |     | NULL    |       |
| City         | varchar(30) | YES  |     | NULL    |       |
| State        | varchar(30) | YES  |     | NULL    |       |
| Occupation   | varchar(40) | YES  |     | NULL    |       |
| Company_Name | varchar(30) | YES  |     | NULL    |       |
| Mobile_no    | varchar(30) | NO   |     | NULL    |       |
+--------------+-------------+------+-----+---------+-------+
10 rows in set (0.00 sec)

mysql> SELECT * FROM customer;
+-------------+--------+--------+----------+-------------+--------+-------------+------------+--------------+------------+
| customer_no | F_name | M_name | L_name   | Address     | City   | State       | Occupation | Company_Name | Mobile_no  |
+-------------+--------+--------+----------+-------------+--------+-------------+------------+--------------+------------+
| 001         | Mili   | Vipul  | Chothani | The address | Pune   | Maharashtra | Engineer   | Google       | 9119843131 |
| 002         | Rudra  | NULL   | Chothani | NisargPride | Mumbai | Maharashtra | Student    | Radcliff     | 9765433297 |
| 003         | Alice  | NULL   | Brooke   | Telco       | Dwarka | Delhi       | Doctor     | AIIMS        | 8765245689 |
+-------------+--------+--------+----------+-------------+--------+-------------+------------+--------------+------------+
3 rows in set (0.00 sec)

mysql> CREATE INDEX idx_city on customer(City);
Query OK, 0 rows affected (0.05 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> CREATE VIEW customer_view as
    -> SELECT F_name, L_name, City, Mobile_no
    -> FROM customer;
Query OK, 0 rows affected (0.01 sec)

mysql> SELECT * FROM customer_view;
+--------+----------+--------+------------+
| F_name | L_name   | City   | Mobile_no  |
+--------+----------+--------+------------+
| Mili   | Chothani | Pune   | 9119843131 |
| Rudra  | Chothani | Mumbai | 9765433297 |
| Alice  | Brooke   | Dwarka | 8765245689 |
+--------+----------+--------+------------+
3 rows in set (0.00 sec)

mysql> CREATE TABLE customer_auto (
    -> customer_no INT PRIMARY KEY AUTO_INCREMENT,
    -> F_name VARCHAR(20),
    -> L_name VARCHAR(20));
Query OK, 0 rows affected (0.03 sec)

mysql> UPDATE customer
    -> SET City = "Mumbai"
    -> WHERE customer_no = "001";
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM customer;
+-------------+--------+--------+----------+-------------+--------+-------------+------------+--------------+------------+
| customer_no | F_name | M_name | L_name   | Address     | City   | State       | Occupation | Company_Name | Mobile_no  |
+-------------+--------+--------+----------+-------------+--------+-------------+------------+--------------+------------+
| 001         | Mili   | Vipul  | Chothani | The address | Mumbai | Maharashtra | Engineer   | Google       | 9119843131 |
| 002         | Rudra  | NULL   | Chothani | NisargPride | Mumbai | Maharashtra | Student    | Radcliff     | 9765433297 |
| 003         | Alice  | NULL   | Brooke   | Telco       | Dwarka | Delhi       | Doctor     | AIIMS        | 8765245689 |
+-------------+--------+--------+----------+-------------+--------+-------------+------------+--------------+------------+
3 rows in set (0.00 sec)

mysql> DELETE FROM customer WHERE customer_no = "002";
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM customer;
+-------------+--------+--------+----------+-------------+--------+-------------+------------+--------------+------------+
| customer_no | F_name | M_name | L_name   | Address     | City   | State       | Occupation | Company_Name | Mobile_no  |
+-------------+--------+--------+----------+-------------+--------+-------------+------------+--------------+------------+
| 001         | Mili   | Vipul  | Chothani | The address | Mumbai | Maharashtra | Engineer   | Google       | 9119843131 |
| 003         | Alice  | NULL   | Brooke   | Telco       | Dwarka | Delhi       | Doctor     | AIIMS        | 8765245689 |
+-------------+--------+--------+----------+-------------+--------+-------------+------------+--------------+------------+
2 rows in set (0.00 sec)

mysql>