CREATE TABLE Students_11(

Student_ID INT PRIMARY KEY,
Student_Name VARCHAR(30),
Dept_ID INT,
Marks INT,
City VARCHAR(30)
);

INSERT INTO Students_11 VALUES(101,'Arun',10,85,'Chennai');
INSERT INTO Students_11 VALUES(102,'Bala',20,65,'Madurai');
INSERT INTO Students_11 VALUES(103,'Charan',10,90,'Coimbatore');
INSERT INTO Students_11 VALUES(104,'Divya',30,75,'Chennai');
INSERT INTO Students_11 VALUES(105,'Ezhil',NULL,55,'Rajapalayam');
INSERT INTO Students_11 VALUES(106,'Gokul',20,95,'Madurai');

SELECT*FROM Students_11;

CREATE TABLE Departments_2(
Dept_ID INT PRIMARY KEY,
Dept_Name VARCHAR(30),
HOD_Name VARCHAR(30)
);

INSERT INTO Departments_2 VALUES(10,'CSE','Ramesh');
INSERT INTO Departments_2 VALUES(20,'ECE','Kumar');
INSERT INTO Departments_2 VALUES(30,'CSBS','Suresh');
INSERT INTO Departments_2 VALUES(40,'Mechanical','Raj');

SELECT*FROM Departments_2;

SELECT S.Student_Name,D.Dept_Name
FROM Students_1 S
INNER JOIN Departments_1 D
ON S.Dept_ID = D.Dept_ID;

SELECT D.Dept_Name,S.Student_Name
FROM Students_1 S
RIGHT JOIN Departments_1 D
ON S.Dept_ID = D.Dept_ID;

SELECT S.Student_Name,D.Dept_Name
FROM Students_1 S
LEFT JOIN Departments_1 D
ON S.Dept_ID = D.Dept_ID

UNION

SELECT S.Student_Name,D.Dept_Name
FROM Students_1 S
RIGHT JOIN Departments_1 D
ON S.Dept_ID = D.Dept_ID;

SELECT * FROM Students_1
WHERE Marks > (SELECT AVG(Marks) FROM Students_1);

SELECT * FROM Students_1
WHERE Marks = (SELECT MAX(Marks) FROM Students_1);

SELECT Student_Name FROM Students_1
WHERE Dept_ID IN (SELECT Dept_ID FROM Departments_1 WHERE Dept_Name = 'CSE');

SELECT Student_Name, Marks FROM Students_1
WHERE Marks > (SELECT Marks FROM Students_1 WHERE Student_Name = 'Bala');

SELECT * FROM Departments_1
WHERE Dept_ID IN (SELECT Dept_ID FROM Students_1 WHERE Dept_ID IS NOT NULL);

CREATE VIEW Students3_View AS
SELECT Student_ID,Student_Name,City FROM Students_1;

SELECT * FROM Students3_View;

CREATE VIEW Department_Students3_View AS
SELECT
    S.Student_Name,
    D.Dept_Name
FROM Students_1 S
INNER JOIN Departments_1 D
ON S.Dept_ID = D.Dept_ID;

SELECT * FROM Department_Students3_View;