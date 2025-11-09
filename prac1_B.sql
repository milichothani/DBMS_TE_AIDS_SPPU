mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| prac1              |
| sakila             |
| sys                |
| world              |
+--------------------+
7 rows in set (0.00 sec)

mysql> use PRAC1;
Database changed
mysql> show tables;
+-----------------+
| Tables_in_prac1 |
+-----------------+
| customer        |
+-----------------+
1 row in set (0.00 sec)

mysql> ALTER TABLE CUSTOMER
    -> MODIFY Mobil_no VARCHAR(15);
Query OK, 0 rows affected (0.10 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> ALTER TABLE CUSTOMER
    -> DROP COLUMN Mname;
Query OK, 0 rows affected (0.03 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> ALTER TABLE CUSTOMER
    -> RENAME COLUMN Cust_no TO Customer_ID;
Query OK, 0 rows affected (0.02 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> ALTER TABLE CUSTOMER
    -> RENAME TO CLIENTS;
Query OK, 0 rows affected (0.03 sec)

mysql> select * from CLIENTS;
+-------------+--------+----------+-------------+--------+-------------+------------+------------+--------------+
| Customer_ID | Fname  | Lname    | Address     | City   | State       | Mobil_no   | Occupation | Company_Name |
+-------------+--------+----------+-------------+--------+-------------+------------+------------+--------------+
| 001         | Mili   | Chothani | The address | Pune   | Maharashtra | 9119843131 | Engineer   | Google       |
| 002         | Rudra  | Chothani | NisragPride | Mumbai | Maharashtra | 9764044192 | Student    | Radcliff     |
| 003         | Rasika | Mekhe    | Telco       | Noida  | Delhi       | 9765432894 | Doctor     | AIMS Delhi   |
+-------------+--------+----------+-------------+--------+-------------+------------+------------+--------------+
3 rows in set (0.00 sec)

mysql>