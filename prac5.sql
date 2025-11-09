mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| prac1              |
| prac2              |
| prac4              |
| rollmerge          |
| sakila             |
| sys                |
| world              |
+--------------------+
10 rows in set (0.01 sec)

mysql> CREATE DATABASE PRAC5;
Query OK, 1 row affected (0.01 sec)

mysql> USE PRAC5;
Database changed
mysql> CREATE TABLE newroll(
    -> roll INT,
    -> Name VARCHAR(20));
Query OK, 0 rows affected (0.04 sec)

mysql> CREATE TABLE oldroll(
    -> roll INT,
    -> Name VARCHAR(20));
Query OK, 0 rows affected (0.03 sec)

mysql> INSERT INTO oldroll VALUES (2, 'Mili'), (2, 'Mili'), (3, 'Jim'), (4, 'Jack'), (3, 'Jhon');
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> INSERT INTO newroll VALUES (2, 'Tom'), (3, 'San');
Query OK, 2 rows affected (0.01 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM newroll;
+------+------+
| roll | Name |
+------+------+
|    2 | Tom  |
|    3 | San  |
+------+------+
2 rows in set (0.00 sec)

mysql> SELECT * FROM oldroll;
+------+------+
| roll | Name |
+------+------+
|    2 | Mili |
|    2 | Mili |
|    3 | Jim  |
|    4 | Jack |
|    3 | Jhon |
+------+------+
5 rows in set (0.00 sec)

mysql> DROP PROCEDURE IF EXISTS rolllist;
Query OK, 0 rows affected, 1 warning (0.00 sec)

mysql> DELIMITER $$
mysql>
mysql> CREATE PROCEDURE rolllist()
    -> BEGIN
    ->     INSERT INTO newroll (roll, name)
    ->     SELECT o.roll, o.name
    ->     FROM oldroll o
    ->     LEFT JOIN newroll n ON o.roll = n.roll
    ->     WHERE n.roll IS NULL;
    ->
    ->     SELECT ROW_COUNT() AS 'Records Inserted';
    -> END $$
Query OK, 0 rows affected (0.01 sec)

mysql>
mysql> DELIMITER ;
mysql> CALL rolllist();
+------------------+
| Records Inserted |
+------------------+
|                1 |
+------------------+
1 row in set (0.01 sec)

Query OK, 0 rows affected (0.01 sec)

mysql> SELECT * FROM newroll;
+------+------+
| roll | Name |
+------+------+
|    2 | Tom  |
|    3 | San  |
|    4 | Jack |
+------+------+
3 rows in set (0.00 sec)

mysql>