CREATE DATABASE BANK;
USE DATABASE BANK;
CREATE SCHEMA HDFC;
CREATE SCHEMA AXIS;
CREATE SCHEMA ICICI;
CREATE TABLE BANK.HDFC.CUSTOMER (
    C_ID NUMBER(10),CNAME VARCHAR(100),MAIL VARCHAR(100),ADDRESS VARCHAR(255),PH_NO VARCHAR(15));

CREATE TABLE IF NOT EXISTS BANK.AXIS.CUSTOMER (
    C_ID NUMBER(10),CNAME VARCHAR(100),MAIL VARCHAR(100),ADDRESS VARCHAR(255),PH_NO VARCHAR(15));

CREATE TABLE IF NOT EXISTS BANK.ICICI.CUSTOMER (
    C_ID NUMBER(10),CNAME VARCHAR(100),MAIL VARCHAR(100),ADDRESS VARCHAR(255),PH_NO VARCHAR(15));

INSERT INTO BANK.HDFC.CUSTOMER VALUES
(101, 'Rahul', 'rahul@gmail.com', 'Bangalore', '9876543210'),
(102, 'Priya', 'priya@gmail.com', 'Hyderabad', '9876543211');

SELECT * FROM BANK.HDFC.CUSTOMER;

INSERT INTO BANK.AXIS.CUSTOMER VALUES
(201, 'Amit', 'amit@gmail.com', 'Chennai', '9876543212'),
(202, 'Sneha', 'sneha@gmail.com', 'Mumbai', '9876543213');

SELECT * FROM BANK.AXIS.CUSTOMER;


INSERT INTO BANK.ICICI.CUSTOMER VALUES
(301, 'Kiran', 'kiran@gmail.com', 'Pune', '9876543214'),
(302, 'Anjali', 'anjali@gmail.com', 'Delhi', '9876543215');

SELECT * FROM BANK.ICICI.CUSTOMER;
USE DATABASE BANK;
USE SCHEMA HDFC;
CREATE TABLE IF NOT EXISTS BANK.HDFC.EMPLOYEE (
    EMP_ID NUMBER(10),EMP_NAME VARCHAR(100),EMAIL VARCHAR(100),PHONE_NO VARCHAR(15),DEPARTMENT VARCHAR(50),
    DESIGNATION VARCHAR(50),SALARY INT,JOIN_DATE DATE,CITY VARCHAR(50));
INSERT INTO BANK.HDFC.EMPLOYEE
(
    EMP_ID,EMP_NAME,EMAIL,PHONE_NO,DEPARTMENT,DESIGNATION,SALARY,JOIN_DATE,CITY) VALUES
(101, 'Rahul Sharma', 'rahul@hdfc.com', '9876500001',
 'IT', 'Developer', 55000, '2022-01-15', 'Bangalore'),

(102, 'Priya Reddy', 'priya@hdfc.com', '9876500002',
 'HR', 'HR Executive', 45000, '2021-03-20', 'Hyderabad'),

(103, 'Amit Kumar', 'amit@hdfc.com', '9876500003',
 'Finance', 'Accountant', 50000, '2020-06-10', 'Chennai'),

(104, 'Sneha Patel', 'sneha@hdfc.com', '9876500004',
 'IT', 'Data Analyst', 60000, '2023-02-05', 'Mumbai'),

(105, 'Kiran Rao', 'kiran@hdfc.com', '9876500005',
 'Sales', 'Sales Executive', 40000, '2022-07-12', 'Pune'),

(106, 'Anjali Singh', 'anjali@hdfc.com', '9876500006',
 'HR', 'HR Manager', 75000, '2019-09-18', 'Delhi'),

(107, 'Vikram Joshi', 'vikram@hdfc.com', '9876500007',
 'IT', 'Software Engineer', 65000, '2021-11-25', 'Bangalore'),

(108, 'Divya Nair', 'divya@hdfc.com', '9876500008',
 'Finance', 'Financial Analyst', 58000, '2020-04-14', 'Kochi'),

(109, 'Arjun Mehta', 'arjun@hdfc.com', '9876500009',
 'Operations', 'Operations Executive', 42000, '2023-05-10', 'Mumbai'),

(110, 'Pooja Verma', 'pooja@hdfc.com', '9876500010',
 'Sales', 'Sales Manager', 80000, '2018-08-22', 'Delhi'),

(111, 'Rohit Gupta', 'rohit@hdfc.com', '9876500011',
 'IT', 'Database Developer', 70000, '2022-10-03', 'Bangalore'),

(112, 'Neha Kapoor', 'neha@hdfc.com', '9876500012',
 'HR', 'Recruiter', 48000, '2021-12-15', 'Pune'),

(113, 'Suresh Babu', 'suresh@hdfc.com', '9876500013',
 'Finance', 'Finance Manager', 90000, '2017-06-30', 'Hyderabad'),

(114, 'Meena Iyer', 'meena@hdfc.com', '9876500014',
 'Operations', 'Operations Manager', 85000, '2019-01-11', 'Chennai'),

(115, 'Naveen Kumar', 'naveen@hdfc.com', '9876500015',
 'IT', 'Snowflake Developer', 95000, '2023-07-19', 'Bangalore'),

(116, 'Swathi Reddy', 'swathi@hdfc.com', '9876500016',
 'Sales', 'Relationship Manager', 62000, '2020-10-08', 'Hyderabad'),

(117, 'Manoj Sharma', 'manoj@hdfc.com', '9876500017',
 'Finance', 'Senior Accountant', 72000, '2018-03-27', 'Mumbai'),

(118, 'Kavya Nair', 'kavya@hdfc.com', '9876500018',
 'IT', 'Data Engineer', 88000, '2022-05-16', 'Kochi'),

(119, 'Deepak Yadav', 'deepak@hdfc.com', '9876500019',
 'Operations', 'Branch Executive', 46000, '2021-08-09', 'Delhi'),

(120, 'Lakshmi Devi', 'lakshmi@hdfc.com', '9876500020',
 'HR', 'HR Specialist', 54000, '2023-09-01', 'Bangalore');

SELECT * FROM BANK.HDFC.EMPLOYEE;
DELETE FROM BANK.HDFC.EMPLOYEE WHERE EMP_ID = 116;
SELECT * FROM BANK.HDFC.EMPLOYEE;
DELETE FROM BANK.HDFC.EMPLOYEE;




INSERT INTO BANK.HDFC.EMPLOYEE
(
    EMP_ID,EMP_NAME,EMAIL,PHONE_NO,DEPARTMENT,DESIGNATION,SALARY,JOIN_DATE,CITY) VALUES
(101, 'Rahul Sharma', 'rahul@hdfc.com', '9876500001',
 'IT', 'Developer', 55000, '2022-01-15', 'Bangalore'),

(102, 'Priya Reddy', 'priya@hdfc.com', '9876500002',
 'HR', 'HR Executive', 45000, '2021-03-20', 'Hyderabad'),

(103, 'Amit Kumar', 'amit@hdfc.com', '9876500003',
 'Finance', 'Accountant', 50000, '2020-06-10', 'Chennai'),

(104, 'Sneha Patel', 'sneha@hdfc.com', '9876500004',
 'IT', 'Data Analyst', 60000, '2023-02-05', 'Mumbai'),

(105, 'Kiran Rao', 'kiran@hdfc.com', '9876500005',
 'Sales', 'Sales Executive', 40000, '2022-07-12', 'Pune'),

(106, 'Anjali Singh', 'anjali@hdfc.com', '9876500006',
 'HR', 'HR Manager', 75000, '2019-09-18', 'Delhi'),

(107, 'Vikram Joshi', 'vikram@hdfc.com', '9876500007',
 'IT', 'Software Engineer', 65000, '2021-11-25', 'Bangalore'),

(108, 'Divya Nair', 'divya@hdfc.com', '9876500008',
 'Finance', 'Financial Analyst', 58000, '2020-04-14', 'Kochi'),

(109, 'Arjun Mehta', 'arjun@hdfc.com', '9876500009',
 'Operations', 'Operations Executive', 42000, '2023-05-10', 'Mumbai'),

(110, 'Pooja Verma', 'pooja@hdfc.com', '9876500010',
 'Sales', 'Sales Manager', 80000, '2018-08-22', 'Delhi'),

(111, 'Rohit Gupta', 'rohit@hdfc.com', '9876500011',
 'IT', 'Database Developer', 70000, '2022-10-03', 'Bangalore'),

(112, 'Neha Kapoor', 'neha@hdfc.com', '9876500012',
 'HR', 'Recruiter', 48000, '2021-12-15', 'Pune'),

(113, 'Suresh Babu', 'suresh@hdfc.com', '9876500013',
 'Finance', 'Finance Manager', 90000, '2017-06-30', 'Hyderabad'),

(114, 'Meena Iyer', 'meena@hdfc.com', '9876500014',
 'Operations', 'Operations Manager', 85000, '2019-01-11', 'Chennai'),

(115, 'Naveen Kumar', 'naveen@hdfc.com', '9876500015',
 'IT', 'Snowflake Developer', 95000, '2023-07-19', 'Bangalore'),

(116, 'Swathi Reddy', 'swathi@hdfc.com', '9876500016',
 'Sales', 'Relationship Manager', 62000, '2020-10-08', 'Hyderabad'),

(117, 'Manoj Sharma', 'manoj@hdfc.com', '9876500017',
 'Finance', 'Senior Accountant', 72000, '2018-03-27', 'Mumbai'),

(118, 'Kavya Nair', 'kavya@hdfc.com', '9876500018',
 'IT', 'Data Engineer', 88000, '2022-05-16', 'Kochi'),

(119, 'Deepak Yadav', 'deepak@hdfc.com', '9876500019',
 'Operations', 'Branch Executive', 46000, '2021-08-09', 'Delhi'),

(120, 'Lakshmi Devi', 'lakshmi@hdfc.com', '9876500020',
 'HR', 'HR Specialist', 54000, '2023-09-01', 'Bangalore');
SELECT * FROM BANK.HDFC.EMPLOYEE;
TRUNCATE TABLE BANK.HDFC.EMPLOYEE;

INSERT INTO BANK.HDFC.EMPLOYEE
(
    EMP_ID,EMP_NAME,EMAIL,PHONE_NO,DEPARTMENT,DESIGNATION,SALARY,JOIN_DATE,CITY) VALUES
(101, 'Rahul Sharma', 'rahul@hdfc.com', '9876500001',
 'IT', 'Developer', 55000, '2022-01-15', 'Bangalore'),

(102, 'Priya Reddy', 'priya@hdfc.com', '9876500002',
 'HR', 'HR Executive', 45000, '2021-03-20', 'Hyderabad'),

(103, 'Amit Kumar', 'amit@hdfc.com', '9876500003',
 'Finance', 'Accountant', 50000, '2020-06-10', 'Chennai'),

(104, 'Sneha Patel', 'sneha@hdfc.com', '9876500004',
 'IT', 'Data Analyst', 60000, '2023-02-05', 'Mumbai'),

(105, 'Kiran Rao', 'kiran@hdfc.com', '9876500005',
 'Sales', 'Sales Executive', 40000, '2022-07-12', 'Pune'),

(106, 'Anjali Singh', 'anjali@hdfc.com', '9876500006',
 'HR', 'HR Manager', 75000, '2019-09-18', 'Delhi'),

(107, 'Vikram Joshi', 'vikram@hdfc.com', '9876500007',
 'IT', 'Software Engineer', 65000, '2021-11-25', 'Bangalore'),

(108, 'Divya Nair', 'divya@hdfc.com', '9876500008',
 'Finance', 'Financial Analyst', 58000, '2020-04-14', 'Kochi'),

(109, 'Arjun Mehta', 'arjun@hdfc.com', '9876500009',
 'Operations', 'Operations Executive', 42000, '2023-05-10', 'Mumbai'),

(110, 'Pooja Verma', 'pooja@hdfc.com', '9876500010',
 'Sales', 'Sales Manager', 80000, '2018-08-22', 'Delhi'),

(111, 'Rohit Gupta', 'rohit@hdfc.com', '9876500011',
 'IT', 'Database Developer', 70000, '2022-10-03', 'Bangalore'),

(112, 'Neha Kapoor', 'neha@hdfc.com', '9876500012',
 'HR', 'Recruiter', 48000, '2021-12-15', 'Pune'),

(113, 'Suresh Babu', 'suresh@hdfc.com', '9876500013',
 'Finance', 'Finance Manager', 90000, '2017-06-30', 'Hyderabad'),

(114, 'Meena Iyer', 'meena@hdfc.com', '9876500014',
 'Operations', 'Operations Manager', 85000, '2019-01-11', 'Chennai'),

(115, 'Naveen Kumar', 'naveen@hdfc.com', '9876500015',
 'IT', 'Snowflake Developer', 95000, '2023-07-19', 'Bangalore'),

(116, 'Swathi Reddy', 'swathi@hdfc.com', '9876500016',
 'Sales', 'Relationship Manager', 62000, '2020-10-08', 'Hyderabad'),

(117, 'Manoj Sharma', 'manoj@hdfc.com', '9876500017',
 'Finance', 'Senior Accountant', 72000, '2018-03-27', 'Mumbai'),

(118, 'Kavya Nair', 'kavya@hdfc.com', '9876500018',
 'IT', 'Data Engineer', 88000, '2022-05-16', 'Kochi'),

(119, 'Deepak Yadav', 'deepak@hdfc.com', '9876500019',
 'Operations', 'Branch Executive', 46000, '2021-08-09', 'Delhi'),

(120, 'Lakshmi Devi', 'lakshmi@hdfc.com', '9876500020',
 'HR', 'HR Specialist', 54000, '2023-09-01', 'Bangalore');

DROP TABLE BANK.HDFC.EMPLOYEE;
SELECT * FROM BANK.HDFC.EMPLOYEE;
UNDROP TABLE BANK.HDFC.EMPLOYEE;
SELECT * FROM BANK.HDFC.EMPLOYEE;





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