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
8 rows in set (0.01 sec)

mysql> CREATE DATABASE PRAC4;
Query OK, 1 row affected (0.02 sec)

mysql> USE PRAC4;
Database changed
mysql> CREATE TABLE Fine(
    -> roll_no INT,
    -> Date DATE,
    -> Amount INT);
Query OK, 0 rows affected (0.05 sec)

mysql> DESC Fine;
+---------+------+------+-----+---------+-------+
| Field   | Type | Null | Key | Default | Extra |
+---------+------+------+-----+---------+-------+
| roll_no | int  | YES  |     | NULL    |       |
| Date    | date | YES  |     | NULL    |       |
| Amount  | int  | YES  |     | NULL    |       |
+---------+------+------+-----+---------+-------+
3 rows in set (0.02 sec)

mysql> CREATE TABLE Borrower(
    -> roll_no INT AUTO_INCREMENT,
    -> Name VARCHAR(30),
    -> Date_of_issue DATE,
    -> Book_name VARCHAR(40),
    -> Status VARCHAR(40),
    -> PRIMARY KEY(roll_no));
Query OK, 0 rows affected (0.05 sec)

mysql> DESC Borrower;
+---------------+-------------+------+-----+---------+----------------+
| Field         | Type        | Null | Key | Default | Extra          |
+---------------+-------------+------+-----+---------+----------------+
| roll_no       | int         | NO   | PRI | NULL    | auto_increment |
| Name          | varchar(30) | YES  |     | NULL    |                |
| Date_of_issue | date        | YES  |     | NULL    |                |
| Book_name     | varchar(40) | YES  |     | NULL    |                |
| Status        | varchar(40) | YES  |     | NULL    |                |
+---------------+-------------+------+-----+---------+----------------+
5 rows in set (0.00 sec)

mysql> INSERT INTO Borrower(Name, Date_of_issue, Book_name, Status) VALUES
    -> ('Mili', '2017-06-15', 'SEPM', 'Issued'),
    -> ('Jack', '2023-08-27', 'TOC', 'Issued'),
    -> ('Jhon', '2023-06-13', 'CN', 'Issued'),
    -> ('Alice', '2023-08-20', 'ISEM', 'Issued'),
    -> ('Tom', '2023-06-24', 'TOC', 'Issued'),
    -> ('Puja', '2023-07-23', 'ISEM', 'Issued');
Query OK, 6 rows affected (0.02 sec)
Records: 6  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM Borrower;
+---------+-------+---------------+-----------+--------+
| roll_no | Name  | Date_of_issue | Book_name | Status |
+---------+-------+---------------+-----------+--------+
|       1 | Mili  | 2017-06-15    | SEPM      | Issued |
|       2 | Jack  | 2023-08-27    | TOC       | Issued |
|       3 | Jhon  | 2023-06-13    | CN        | Issued |
|       4 | Alice | 2023-08-20    | ISEM      | Issued |
|       5 | Tom   | 2023-06-24    | TOC       | Issued |
|       6 | Puja  | 2023-07-23    | ISEM      | Issued |
+---------+-------+---------------+-----------+--------+
6 rows in set (0.00 sec)

mysql> DELIMITER $$
mysql>
mysql> CREATE PROCEDURE studfine(IN roll INT, IN nm VARCHAR(50))
    -> BEGIN
    ->     DECLARE i_date DATE;
    ->     DECLARE diff INT;
    ->     DECLARE fine_amt INT;
    ->
    ->     -- Exception handler for any SQL error
    ->     DECLARE EXIT HANDLER FOR SQLEXCEPTION
    ->     BEGIN
    ->         SELECT 'Table or record not found' AS ErrorMessage;
    ->     END;
    ->
    ->     -- Get issue date
    ->     SELECT Date_of_issue INTO i_date
    ->     FROM Borrower
    ->     WHERE roll_no = roll AND Name = nm;
    ->
    ->     -- Calculate number of days since issued
    ->     SELECT DATEDIFF(CURDATE(), i_date) INTO diff;
    ->
    ->     -- Fine calculation
    ->     IF diff >= 15 AND diff <= 30 THEN
    ->         SET fine_amt = (diff - 15) * 5;
    ->         INSERT INTO Fine VALUES (roll, CURDATE(), fine_amt);
    ->     ELSEIF diff > 30 THEN
    ->         SET fine_amt = (diff - 30) * 50;
    ->         INSERT INTO Fine VALUES (roll, CURDATE(), fine_amt);
    ->     END IF;
    ->
    ->     -- Update book status
    ->     UPDATE Borrower
    ->     SET Status = 'Return'
    ->     WHERE roll_no = roll AND Name = nm;
    -> END$$
Query OK, 0 rows affected (0.03 sec)

mysql>
mysql> DELIMITER ;
mysql> call studfine(1, 'Mili');
Query OK, 1 row affected (0.03 sec)

mysql> select * from Borrower;
+---------+-------+---------------+-----------+--------+
| roll_no | Name  | Date_of_issue | Book_name | Status |
+---------+-------+---------------+-----------+--------+
|       1 | Mili  | 2017-06-15    | SEPM      | Return |
|       2 | Jack  | 2023-08-27    | TOC       | Issued |
|       3 | Jhon  | 2023-06-13    | CN        | Issued |
|       4 | Alice | 2023-08-20    | ISEM      | Issued |
|       5 | Tom   | 2023-06-24    | TOC       | Issued |
|       6 | Puja  | 2023-07-23    | ISEM      | Issued |
+---------+-------+---------------+-----------+--------+
6 rows in set (0.00 sec)

mysql> select * from Fine;
+---------+------------+--------+
| roll_no | Date       | Amount |
+---------+------------+--------+
|       1 | 2025-11-09 | 151950 |
+---------+------------+--------+
1 row in set (0.00 sec)

mysql> call studfine(3, 'Jhon');
Query OK, 1 row affected (0.02 sec)

mysql> select * from Borrower;
+---------+-------+---------------+-----------+--------+
| roll_no | Name  | Date_of_issue | Book_name | Status |
+---------+-------+---------------+-----------+--------+
|       1 | Mili  | 2017-06-15    | SEPM      | Return |
|       2 | Jack  | 2023-08-27    | TOC       | Issued |
|       3 | Jhon  | 2023-06-13    | CN        | Return |
|       4 | Alice | 2023-08-20    | ISEM      | Issued |
|       5 | Tom   | 2023-06-24    | TOC       | Issued |
|       6 | Puja  | 2023-07-23    | ISEM      | Issued |
+---------+-------+---------------+-----------+--------+
6 rows in set (0.00 sec)

mysql> select * from Fine;
+---------+------------+--------+
| roll_no | Date       | Amount |
+---------+------------+--------+
|       1 | 2025-11-09 | 151950 |
|       3 | 2025-11-09 |  42500 |
+---------+------------+--------+
2 rows in set (0.00 sec)

mysql>