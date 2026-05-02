use learningDB;
-----------------------------------------------------
create table student(
StudentID int not null,
StudentName varchar(50) not null,
StudentAge int not null,
CONSTRAINT PK_student PRIMARY KEY (StudentID),
CONSTRAINT Check_Age CHECK(StudentAge > 18)
);
-------------------------------------------------------
Create table Departments(
DepartmentID INT NOT NULL IDENTITY(1,1),
DepartmentName VARCHAR(50) NOT NULL,
Constraint PK_deptID PRIMARY KEY(DepartmentID),
Constraint Unique_deptName UNIQUE(DepartmentName)
)
-------------------------------------------------------
--Create a table called Employees
--Columns:
--EmployeeId
--EmployeeName
--Salary
--Email
--Conditions:
--EmployeeId should be Primary Key
--Salary default should be 25000
--Email should be UNIQUE
--Salary should not be negative

Create table Employees
(
EmployeeId int NOT NULL  IDENTITY(1,1),
EmployeeName varchar(50) NOT NULL,
Salary int NOT NULL CONSTRAINT DefaultSal DEFAULT 2500,
Email varchar(20) NOT NULL,
CONSTRAINT PK_EmpId PRIMARY KEY(EmployeeId),
CONSTRAINT UniqueEmail UNIQUE(Email),
CONSTRAINT PostiveSal CHECK(Salary > 0)
)