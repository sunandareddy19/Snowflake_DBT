create database college;
use college;
create schema college.Mits;
create schema college. Vit;
create schema college.SGMS;
CREATE TABLE college.Mits.student (sid INT PRIMARY KEY,name VARCHAR(50),address VARCHAR(100),marks INT,phone VARCHAR(15));
INSERT INTO college. Mits.student VALUES
(1, 'Rahul', 'Bangalore', 85, '9876543210'),
(2, 'Priya', 'Mysore', 90, '9876543211'),
(3, 'Arun', 'Chennai', 78, '9876543212'),
(4, 'Sneha', 'Hyderabad', 88, '9876543213'),
(5, 'Kiran', 'Mumbai', 76, '9876543214'),
(6, 'Divya', 'Pune', 92, '9876543215'),
(7, 'Ravi', 'Delhi', 81, '9876543216'),
(8, 'Anu', 'Kochi', 95, '9876543217'),
(9, 'Manoj', 'Vijayawada', 70, '9876543218'),
(10, 'Pooja', 'Tumkur', 89, '9876543219');
select * from college.Mits.student;
CREATE TABLE college.vit.student (sid INT PRIMARY KEY,name VARCHAR(50),address VARCHAR(100),marks INT,phone VARCHAR(15));
INSERT INTO college.vit.student VALUES
(1, 'Akhil', 'Bangalore', 82, '9123456780'),
(2, 'Meghana', 'Chennai', 91, '9123456781'),
(3, 'Varun', 'Vellore', 75, '9123456782'),
(4, 'Kavya', 'Hyderabad', 88, '9123456783'),
(5, 'Rohit', 'Pune', 79, '9123456784'),
(6, 'Nisha', 'Mumbai', 94, '9123456785'),
(7, 'Sandeep', 'Delhi', 86, '9123456786'),
(8, 'Harini', 'Mysore', 90, '9123456787'),
(9, 'Karthik', 'Coimbatore', 72, '9123456788'),
(10, 'Deepa', 'Kochi', 89, '9123456789');
select * from college.vit.student;
CREATE TABLE college.SGMS.student (sid INT PRIMARY KEY,name VARCHAR(50),address VARCHAR(100),marks INT,phone VARCHAR(15));
INSERT INTO college.SGMS.student VALUES
(1, 'Aditya', 'Tumkur', 87, '9234567890'),
(2, 'Pallavi', 'Mandya', 92, '9234567891'),
(3, 'Naveen', 'Hassan', 78, '9234567892'),
(4, 'Swathi', 'Davangere', 85, '9234567893'),
(5, 'Pranav', 'Belgaum', 81, '9234567894'),
(6, 'Aishwarya', 'Udupi', 96, '9234567895'),
(7, 'Girish', 'Shimoga', 74, '9234567896'),
(8, 'Keerthi', 'Chitradurga', 89, '9234567897'),
(9, 'Sumanth', 'Chikmagalur', 83, '9234567898'),
(10, 'Bhavana', 'Hospet', 90, '9234567899');
select * from college.SGMS.student;
SELECT sid, name, marks from college.Mits.student;
select * from college.Vit.student where marks > 80;
delete from SGMS.student where sid = 5;
delete from Mits.student where name = 'Rahul';
Truncate table Vit.student;
drop table SGMS.student;
drop schema Vit;
drop database college;
undrop database college;