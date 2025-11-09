mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| sakila             |
| sys                |
| world              |
+--------------------+
6 rows in set (0.00 sec)

mysql> CREATE DATABASE PRAC1;
Query OK, 1 row affected (0.01 sec)

mysql> USE PRAC1;
Database changed
mysql> CREATE TABLE CUSTOMER(
    -> Cust_no VARCHAR(10) PRIMARY KEY,
    -> Fname VARCHAR(20) NOT NULL,
    -> Mname VARCHAR(20),
    -> Lname VARCHAR(40) NOT NULL,
    -> Address VARCHAR(40),
    -> City VARCHAR(30),
    -> State VARCHAR(40),
    -> Mobil_no VARCHAR(10) NOT NULL,
    -> Occupation VARCHAR(20),
    -> Company_Name VARCHAR(40)
    -> );
Query OK, 0 rows affected (0.04 sec)

mysql> DESC CUSTOMER;
+--------------+-------------+------+-----+---------+-------+
| Field        | Type        | Null | Key | Default | Extra |
+--------------+-------------+------+-----+---------+-------+
| Cust_no      | varchar(10) | NO   | PRI | NULL    |       |
| Fname        | varchar(20) | NO   |     | NULL    |       |
| Mname        | varchar(20) | YES  |     | NULL    |       |
| Lname        | varchar(40) | NO   |     | NULL    |       |
| Address      | varchar(40) | YES  |     | NULL    |       |
| City         | varchar(30) | YES  |     | NULL    |       |
| State        | varchar(40) | YES  |     | NULL    |       |
| Mobil_no     | varchar(10) | NO   |     | NULL    |       |
| Occupation   | varchar(20) | YES  |     | NULL    |       |
| Company_Name | varchar(40) | YES  |     | NULL    |       |
+--------------+-------------+------+-----+---------+-------+
10 rows in set (0.01 sec)

mysql> INSERT INTO CUSTOMER(Cust_no, Fname, Mname, Lname, Address, City, State, Mobil_no, Occupation, Company_Name) VALUES
    -> ('001', 'Mili', NULL, 'Chothani', 'The address', 'Pune', 'Maharashtra', '9119843131', 'Engineer', 'Google'),
    -> ('002', 'Rudra', NULL, 'Chothani', 'NisragPride', 'Mumbai', 'Maharashtra', '9764044192', 'Student', 'Radcliff'),
    -> ('003', 'Rasika', NULL, 'Mekhe', 'Telco', 'Noida', 'Delhi', '9765432894', 'Doctor', 'AIMS Delhi');
Query OK, 3 rows affected (0.01 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> show tables;
+-----------------+
| Tables_in_prac1 |
+-----------------+
| customer        |
+-----------------+
1 row in set (0.01 sec)

mysql> select * from CUSTOMER;
+---------+--------+-------+----------+-------------+--------+-------------+------------+------------+--------------+
| Cust_no | Fname  | Mname | Lname    | Address     | City   | State       | Mobil_no   | Occupation | Company_Name |
+---------+--------+-------+----------+-------------+--------+-------------+------------+------------+--------------+
| 001     | Mili   | NULL  | Chothani | The address | Pune   | Maharashtra | 9119843131 | Engineer   | Google       |
| 002     | Rudra  | NULL  | Chothani | NisragPride | Mumbai | Maharashtra | 9764044192 | Student    | Radcliff     |
| 003     | Rasika | NULL  | Mekhe    | Telco       | Noida  | Delhi       | 9765432894 | Doctor     | AIMS Delhi   |
+---------+--------+-------+----------+-------------+--------+-------------+------------+------------+--------------+
3 rows in set (0.00 sec)

mysql>