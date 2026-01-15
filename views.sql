CREATE VIEW DepartmentPerformance AS
SELECT 
    d.DeptName,
    COUNT(e.EnrollmentID) as TotalEnrollments,
    AVG(e.FinalGrade) as AverageGPA
FROM Departments d
JOIN Courses c ON d.DeptID = c.DeptID
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DeptName;



CREATE VIEW EnrollmentTrends AS
SELECT 
    s.Year,
    s.Term,
    COUNT(DISTINCT e.StudentID) as TotalStudents,
    COUNT(e.CourseID) as TotalCourseRegistrations
FROM Semesters s
JOIN Enrollments e ON s.SemesterID = e.SemesterID
GROUP BY s.Year, s.Term
ORDER BY s.Year DESC, s.Term;