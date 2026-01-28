CREATE DATABASE college_db;
USE college_db;

CREATE TABLE Student (
    VTU_Number VARCHAR(15) PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    Phone VARCHAR(15),
    Department VARCHAR(30)
);

CREATE TABLE Course (
    Course_Code VARCHAR(10) PRIMARY KEY,
    Course_Name VARCHAR(50),
    Faculty_Id VARCHAR(10),
    Student_ID VARCHAR(15),
    Faculty_Email VARCHAR(50),
    FOREIGN KEY (Student_ID) REFERENCES Student(VTU_Number)
);

INSERT INTO Student VALUES
('1VTU22CS011','Rohit Sharma','rohit@gmail.com','9876501111','CSE'),
('1VTU22EC012','Ananya Patel','ananya@gmail.com','9876502222','ECE'),
('1VTU22ME013','Suresh Kumar','suresh@gmail.com','9876503333','ME'),
('1VTU22IS014','Neha Singh','neha@gmail.com','9876504444','ISE'),
('1VTU22CS015','Arjun Reddy','arjun@gmail.com','9876505555','CSE');

INSERT INTO Course VALUES
('CS201','Java Programming','F101','1VTU22CS011','javafac@gmail.com'),
('EC202','Digital Electronics','F102','1VTU22EC012','delec@gmail.com'),
('ME203','Fluid Mechanics','F103','1VTU22ME013','fluid@gmail.com'),
('IS204','Software Testing','F104','1VTU22IS014','testing@gmail.com'),
('CS205','Artificial Intelligence','F105','1VTU22CS015','aifac@gmail.com');

SELECT * FROM Student;
SELECT * FROM Course;

SELECT COUNT(*) FROM Student;

SELECT * FROM Student ORDER BY Name;

SELECT * FROM Student ORDER BY VTU_Number ASC;

SELECT * FROM Student WHERE Department='CSE';
