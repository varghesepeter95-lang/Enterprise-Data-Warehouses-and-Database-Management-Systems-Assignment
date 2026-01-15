-- 1. Departments (Parent Table)
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(100) NOT NULL UNIQUE,
    OfficeLocation VARCHAR(100)
);

-- 2. Semesters (Parent Table)
CREATE TABLE Semesters (
    SemesterID INT PRIMARY KEY,
    Term VARCHAR(20) NOT NULL, 
    Year INT NOT NULL,
    StartDate DATE,
    EndDate DATE
);

-- 3. Clubs (Parent Table)
CREATE TABLE Clubs (
    ClubID INT PRIMARY KEY,
    ClubName VARCHAR(100) NOT NULL UNIQUE,
    Budget DECIMAL(10, 2) DEFAULT 0.00
);

-- 4. Students (Child of nothing currently, could be linked to Dept but keeping simple)
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    EnrollmentDate DATE DEFAULT CURRENT_DATE
);

-- 5. Instructors (Child of nothing strictly, linked via junction later)
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    HireDate DATE
);

-- 6. Courses (Child of Departments)
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseCode VARCHAR(10) UNIQUE NOT NULL,
    CourseName VARCHAR(100) NOT NULL,
    Credits INT CHECK (Credits > 0),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- 7. Enrollments (Junction: Student <-> Course)
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    SemesterID INT,
    FinalGrade DECIMAL(5, 2) CHECK (FinalGrade BETWEEN 0 AND 100),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    FOREIGN KEY (SemesterID) REFERENCES Semesters(SemesterID),
    UNIQUE (StudentID, CourseID, SemesterID) 
);

-- 8. Club_Memberships (Junction: Student <-> Club)
CREATE TABLE Club_Memberships (
    MembershipID INT PRIMARY KEY,
    StudentID INT,
    ClubID INT,
    JoinDate DATE DEFAULT CURRENT_DATE,
    Role VARCHAR(50) DEFAULT 'Member',
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (ClubID) REFERENCES Clubs(ClubID)
);

-- 9. Dept_Affiliations (Junction: Instructor <-> Department)
CREATE TABLE Dept_Affiliations (
    AffiliationID INT PRIMARY KEY,
    InstructorID INT,
    DeptID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructors(InstructorID),
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- 10. Course_Prerequisites (Junction: Course <-> Course)
CREATE TABLE Course_Prerequisites (
    PrereqID INT PRIMARY KEY,
    CourseID INT, 
    PrereqCourseID INT,
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    FOREIGN KEY (PrereqCourseID) REFERENCES Courses(CourseID)
);





-- Insert Departments
INSERT INTO Departments VALUES 
(1, 'Computer Science', 'Building A, Room 101'),
(2, 'Mathematics', 'Building B, Room 202'),
(3, 'Physics', 'Building C, Room 303');

-- Insert Semesters
INSERT INTO Semesters VALUES 
(1, 'Fall', 2023, '2023-09-01', '2023-12-20'),
(2, 'Spring', 2024, '2024-01-15', '2024-05-10');

-- Insert Clubs
INSERT INTO Clubs VALUES 
(10, 'Robotics Club', 5000.00),
(20, 'Chess Club', 500.00),
(30, 'Debate Society', 1200.00);

-- Insert Students
INSERT INTO Students VALUES 
(101, 'Alice', 'Johnson', 'alice.j@uni.edu', '2022-09-01'),
(102, 'Bob', 'Smith', 'bob.s@uni.edu', '2022-09-01'),
(103, 'Charlie', 'Brown', 'charlie.b@uni.edu', '2023-01-15'),
(104, 'Diana', 'Prince', 'diana.p@uni.edu', '2023-09-01'),
(105, 'Evan', 'Wright', 'evan.w@uni.edu', '2023-09-01');

-- Insert Instructors
INSERT INTO Instructors VALUES 
(1, 'Dr. Alan', 'Turing', 'alan.t@uni.edu', '2015-08-01'),
(2, 'Dr. Marie', 'Curie', 'marie.c@uni.edu', '2018-08-01'),
(3, 'Prof. Isaac', 'Newton', 'isaac.n@uni.edu', '2010-01-01');

-- Insert Courses (Linking to Departments)
INSERT INTO Courses VALUES 
(1001, 'CS101', 'Intro to Programming', 4, 1),
(1002, 'CS102', 'Data Structures', 4, 1),
(2001, 'MATH101', 'Calculus I', 3, 2),
(3001, 'PHYS101', 'General Physics', 4, 3),
(1003, 'CS300', 'Database Systems', 3, 1);

-- Insert Enrollments (Linking Students, Courses, Semesters)
INSERT INTO Enrollments VALUES 
(1, 101, 1001, 1, 85.50), 
(2, 101, 2001, 1, 90.00), 
(3, 102, 1001, 1, 78.00), 
(4, 103, 3001, 1, 65.00), 
(5, 104, 1003, 2, 92.50), 
(6, 105, 1002, 2, 88.00), 
(7, 102, 3001, 1, 45.00); 

-- Insert Club Memberships
INSERT INTO Club_Memberships VALUES 
(1, 101, 10, '2022-09-10', 'President'),
(2, 102, 10, '2022-09-15', 'Member'),
(3, 103, 20, '2023-02-01', 'Member'),
(4, 104, 30, '2023-09-10', 'Treasurer');

-- Insert Dept Affiliations (Instructors to Depts)
INSERT INTO Dept_Affiliations VALUES 
(1, 1, 1), 
(2, 2, 3), 
(3, 3, 2), 
(4, 1, 2); 

-- Insert Course Prerequisites
INSERT INTO Course_Prerequisites VALUES 
(1, 1002, 1001), 
(2, 1003, 1002); 


