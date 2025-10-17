--STUDENTS RECORD
CREATE DATABASE Students_records;
USE Students_records;
-- Each student can enroll in multiple courses (1-to-Many with Enrollments)
CREATE TABLE Student(
  StudentID INT PRIMARY KEY NOT NULL,
  FirstName VARCHAR(10) NOT NULL,
  LastName VARCHAR(10),
  BirthDate DATE NOT NULL,
  Gender ENUM('Male','Female') NOT NULL,
  Email VARCHAR(100) UNIQUE NOT NULL,
  Phone VARCHAR(18) NOT NULL,
  INDEX idx_email (Email)
);
-- Each course can have multiple students enrolled (1-to-Many with Enrollments)
CREATE TABLE Courses(
  CourseID INT PRIMARY KEY NOT NULL,
  CourseName VARCHAR(15) UNIQUE NOT NULL,
  Credits INT NOT NULL CHECK (Credits > 0),
  Department VARCHAR(15),
  INDEX idx_course_name (CourseName)
);
-- One student can enroll in many courses
-- One course can have many students
CREATE TABLE Enrollments(
  EnrollmentID INT PRIMARY KEY NOT NULL,
  StudentID INT NOT NULL, 
  CourseID INT NOT NULL, 
  EnrollmentDate DATE DEFAULT CURRENT_DATE,
  FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
  FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
  INDEX idx_studentID(StudentID),
  INDEX idx_courseID(CourseID)
);
-- Each enrollment can have a grade (1-to-1 with Enrollment)
CREATE TABLE Grades(
  GradeID INT PRIMARY KEY,
  EnrollmentID INT, 
  Grade INT CHECK (Grade BETWEEN 0 AND 100), 
  FOREIGN KEY (EnrollmentID) REFERENCES Enrollments(EnrollmentID)
);
