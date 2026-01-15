SELECT 
    s.FirstName, 
    s.LastName, 
    c.CourseCode, 
    c.CourseName, 
    e.FinalGrade 
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = e.CourseID
ORDER BY s.LastName;



SELECT FirstName, LastName, FinalGrade
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.FinalGrade > (SELECT AVG(FinalGrade) FROM Enrollments);



SELECT 
    s.LastName,
    c.CourseCode,
    e.FinalGrade,
    CASE 
        WHEN e.FinalGrade >= 90 THEN 'A'
        WHEN e.FinalGrade >= 80 THEN 'B'
        WHEN e.FinalGrade >= 70 THEN 'C'
        WHEN e.FinalGrade >= 60 THEN 'D'
        ELSE 'F'
    END AS LetterGrade
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID;



SELECT 
    d.DeptName,
    s.LastName,
    e.FinalGrade,
    RANK() OVER (PARTITION BY d.DeptName ORDER BY e.FinalGrade DESC) as RankInDept
FROM Enrollments e
JOIN Courses c ON e.CourseID = c.CourseID
JOIN Departments d ON c.DeptID = d.DeptID
JOIN Students s ON e.StudentID = s.StudentID;



SELECT 
    c.CourseName,
    AVG(e.FinalGrade) as CourseAverage
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseName
HAVING AVG(e.FinalGrade) < 75;



