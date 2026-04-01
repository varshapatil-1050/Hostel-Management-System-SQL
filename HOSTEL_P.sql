CREATE DATABASE HOSTEL;
USE HOSTEL;
---USER LOGIN SYSTEM
CREATE TABLE Users (
user_id INT PRIMARY KEY IDENTITY,
username VARCHAR(50) UNIQUE,
password VARCHAR(100),
role VARCHAR(20),
student_id INT NULL
);
--STUDENTS
CREATE TABLE Students(
student_id INT PRIMARY KEY IDENTITY,
name VARCHAR(100),
usn VARCHAR(20),
department VARCHAR(50),
phone VARCHAR(15),
email VARCHAR(100)
);
--ROOMS
CREATE TABLE Rooms(
room_id INT PRIMARY KEY,
block VARCHAR(10),
capacity INT
);
--ROOM ALLOCATION
CREATE TABLE RoomAllocation(
allocation_id INT PRIMARY KEY IDENTITY,
student_id INT,
room_id INT,
allocation_date DATE
);
--ATTENDANCE
CREATE TABLE Attendance(
attendance_id INT PRIMARY KEY IDENTITY,
student_id INT,
attendance_date DATE,
status VARCHAR(10)
);
--COMPLAINTS
CREATE TABLE Complaints(
complaint_id INT PRIMARY KEY IDENTITY,
student_id INT,
complaint_text VARCHAR(255),
complaint_date DATE,
status VARCHAR(20)
);
--HOSTEL BLOCKS
CREATE TABLE Blocks(
block_id INT PRIMARY KEY,
block_name VARCHAR(20)
);
--WARDENS
CREATE TABLE Wardens(
warden_id INT PRIMARY KEY IDENTITY,
name VARCHAR(100),
phone VARCHAR(15),
block_id INT
);
--PAYMENTS
CREATE TABLE Payments(
payment_id INT PRIMARY KEY IDENTITY,
student_id INT,
amount DECIMAL(10,2),
payment_date DATE,
status VARCHAR(20)
);
---VISITORS
CREATE TABLE Visitors(
visitor_id INT PRIMARY KEY IDENTITY,
student_id INT,
visitor_name VARCHAR(100),
visit_date DATE
);
--Student + Room Details
SELECT s.name, s.department, r.room_id
FROM Students s
JOIN RoomAllocation ra
ON s.student_id = ra.student_id
JOIN Rooms r
ON ra.room_id = r.room_id;

--Complaint Details
SELECT s.name, c.complaint_text, c.status
FROM Complaints c
JOIN Students s
ON c.student_id = s.student_id;

--Attendance Report
SELECT s.name, a.attendance_date, a.status
FROM Attendance a
JOIN Students s
ON a.student_id = s.student_id;

--Attendance Ranking
SELECT 
student_id,
COUNT(*) AS present_days,
RANK() OVER (ORDER BY COUNT(*) DESC) AS rank_position
FROM Attendance
WHERE status='Present'
GROUP BY student_id;

--Complaint History
SELECT
student_id,
complaint_date,
COUNT(*) OVER(PARTITION BY student_id ORDER BY complaint_date)
AS complaint_sequence
FROM Complaints;

--Department Student Numbering
SELECT
name,
department,
ROW_NUMBER() OVER(PARTITION BY department ORDER BY name) AS dept_rank
FROM Students;

--Total Students per Department
SELECT department, COUNT(*) AS total_students
FROM Students
GROUP BY department;

--Room Occupancy
SELECT room_id, COUNT(student_id) AS occupants
FROM RoomAllocation
GROUP BY room_id;

--Monthly Complaints
SELECT 
MONTH(complaint_date) AS month,
COUNT(*) AS total_complaints
FROM Complaints
GROUP BY MONTH(complaint_date);

INSERT INTO Blocks VALUES
(1,'A Block'),
(2,'B Block'),
(3,'C Block');

INSERT INTO Rooms VALUES
(101,'A',3),
(102,'A',3),
(201,'B',2),
(202,'B',2),
(301,'C',4);

INSERT INTO Students (name,usn,department,phone,email) VALUES
('Rahul Sharma','1RV21CS001','Computer Science','9876543210','rahul@gmail.com'),
('Priya Nair','1RV21CS002','Computer Science','9876543211','priya@gmail.com'),
('Arjun Reddy','1RV21ME003','Mechanical','9876543212','arjun@gmail.com'),
('Sneha Patel','1RV21EC004','Electronics','9876543213','sneha@gmail.com'),
('Kiran Kumar','1RV21CS005','Computer Science','9876543214','kiran@gmail.com');

INSERT INTO RoomAllocation (student_id,room_id,allocation_date) VALUES
(1,101,'2025-06-01'),
(2,101,'2025-06-01'),
(3,201,'2025-06-01'),
(4,202,'2025-06-01'),
(5,301,'2025-06-01');

INSERT INTO Attendance (student_id,attendance_date,status) VALUES
(1,'2025-07-01','Present'),
(2,'2025-07-01','Present'),
(3,'2025-07-01','Absent'),
(4,'2025-07-01','Present'),
(5,'2025-07-01','Present'),

(1,'2025-07-02','Present'),
(2,'2025-07-02','Absent'),
(3,'2025-07-02','Present'),
(4,'2025-07-02','Present'),
(5,'2025-07-02','Present');

INSERT INTO Complaints (student_id,complaint_text,complaint_date,status) VALUES
(1,'WiFi not working','2025-07-02','Open'),
(2,'Water leakage','2025-07-03','Resolved'),
(3,'Fan not working','2025-07-03','Open'),
(4,'Room cleaning issue','2025-07-04','Pending');

INSERT INTO Payments (student_id,amount,payment_date,status) VALUES
(1,50000,'2025-06-01','Paid'),
(2,50000,'2025-06-02','Paid'),
(3,50000,'2025-06-03','Pending'),
(4,50000,'2025-06-04','Paid'),
(5,50000,'2025-06-05','Paid');

INSERT INTO Visitors (student_id,visitor_name,visit_date) VALUES
(1,'Father','2025-07-05'),
(2,'Mother','2025-07-05'),
(3,'Brother','2025-07-06');

INSERT INTO Wardens (name,phone,block_id) VALUES
('Mr. Ramesh','9123456780',1),
('Mrs. Kavitha','9123456781',2);

INSERT INTO Users (username,password,role,student_id) VALUES
('admin','admin123','admin',NULL),
('rahul','123','student',1),
('priya','123','student',2);