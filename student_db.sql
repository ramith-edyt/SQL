CREATE DATABASE StudentDB;

USE StudentDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Major VARCHAR(50)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

CREATE TABLE Grades (
    StudentID INT,
    CourseID INT,
    Grade CHAR(2),
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Students VALUES (1, 'Alice', 20, 'CS');
INSERT INTO Students VALUES (2, 'Bob', 21, 'IT');
INSERT INTO Students VALUES (3, 'Charlie', 22, 'ECE');

INSERT INTO Courses VALUES (101, 'Data Structures', 4);
INSERT INTO Courses VALUES (102, 'Databases', 3);
INSERT INTO Courses VALUES (103, 'Algorithms', 4);

INSERT INTO Grades VALUES (1, 101, 'A');
INSERT INTO Grades VALUES (1, 102, 'B');
INSERT INTO Grades VALUES (2, 101, 'B');
INSERT INTO Grades VALUES (2, 103, 'A');
INSERT INTO Grades VALUES (3, 102, 'A');
INSERT INTO Grades VALUES (3, 103, 'B');


SELECT * FROM Students;

SELECT s.Name, c.CourseName, g.Grade
FROM Students s
JOIN Grades g ON s.StudentID = g.StudentID
JOIN Courses c ON g.CourseID = c.CourseID
WHERE s.StudentID = 1;

SELECT s.Name, c.CourseName, g.Grade
FROM Students s
JOIN Grades g ON s.StudentID = g.StudentID
JOIN Courses c ON g.CourseID = c.CourseID
WHERE g.Grade = 'A';
