CREATE DATABASE SPA101DB

USE SPA101DB

CREATE TABLE Student 
(
	StudentID INT PRIMARY KEY,
	FullName NVARCHAR(50),
	Age INT,
	Email NVARCHAR(50) UNIQUE,
	[Password] NVARCHAR(50) NOT NULL
)

INSERT INTO Student (StudentID, FullName, Age, Email, [Password])
VALUES (1,'MehemmedEli', 19, 'eli@gmail.com', 'eli123'),
(2,'Elton', 19, 'elton@gmail.com', 'elton123'),
(3,'Simare', 19, 'simare@gmail.com', 'simare123'),
(4,'Elnur', 19, 'elnur@gmail.com', 'elnur123'),
(5,'Fatime', 19, 'fatime@gmail.com', 'fatime123');

SELECT * FROM Student
GO
--VIEW
CREATE VIEW StudentInfo
AS
SELECT s.FullName, s.Age FROM Student s
GO
SELECT * FROM StudentInfo
GO
--STORED PROCEDURE
CREATE PROCEDURE st_MyProcedure @id INT
as
 SELECT s.FullName, s.Email, s.Age FROM Student s
 WHERE StudentID = @id 


EXEC st_MyProcedure 1;
GO
CREATE PROCEDURE st_MyProcedure1 @password NVARCHAR(50), @fullName NVARCHAR(50)
AS
SELECT s.FullName, s.Age FROM Student s
WHERE [Password] = @password AND FullName = @fullName

EXEC st_MyProcedure1 'eli123', 'MehemmedEli'
GO

CREATE PROCEDURE st_AddStudent 
@id INT, @fullName NVARCHAR(50), @age INT, @email NVARCHAR(50), @password NVARCHAR(50)
AS
INSERT INTO Student (StudentID, FullName, Age, Email, [Password])
VALUES (@id, @fullName, @age, @email, @password)
SELECT * FROM Student

EXEC st_AddStudent 7, 'Ferid', 19, 'ferid@gmail.com', 'ferid123'
GO
--TRIGGER
CREATE TRIGGER MyTrigger 
ON Student
FOR INSERT, UPDATE, DELETE
AS
BEGIN
SELECT * FROM Student 
END;

INSERT INTO Student (StudentID, FullName, Age, Email, [Password])
VALUES (6,'Xaver', 19, 'xaver@gmail.com', 'xaver123');

