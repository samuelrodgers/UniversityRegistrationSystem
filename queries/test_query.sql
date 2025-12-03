-- Query 1
-- List all Departments in a specific College and the total
-- number of catalog Courses each department offers.

SELECT 
    d.DeptID,
    d.DeptName,
    COUNT(c.CourseCode) AS total_courses
FROM college AS co
JOIN department AS d 
    ON d.CollegeID = co.CollegeID
LEFT JOIN course AS c
    ON c.DeptID = d.DeptID
WHERE co.CollegeName = 'College of Engineering'
GROUP BY d.DeptID, d.DeptName
ORDER BY d.DeptName;



-- Query 2
-- Find all students enrolled in any section of a specific
-- course (e.g., "CPSC 150") in a specific semester.

SELECT DISTINCT
    s.StudentID,
    s.Name
FROM student AS s
JOIN enrollment AS e 
    ON s.StudentID = e.StudentID
JOIN section AS sec
    ON e.CRN = sec.CRN
JOIN course AS c
    ON sec.CourseCode = c.CourseCode
WHERE c.CourseCode = 'CS101'
  AND sec.Season = 'Fall' AND sec.Year = 2025
ORDER BY s.Name;



-- Query 3
-- Retrieve the full transcript for a specific student.

SELECT
    c.CourseCode,
    c.Title,
    CONCAT(sec.Season, ' ', sec.Year) AS Semester,
    AVG(g.GradeValue) AS Grade
FROM enrollment AS e
JOIN section AS sec
    ON e.CRN = sec.CRN
JOIN course AS c
    ON sec.CourseCode = c.CourseCode
LEFT JOIN grade AS g
    ON g.CRN = e.CRN AND g.StudentID = e.StudentID
WHERE e.StudentID = 1003
GROUP BY c.CourseCode, c.Title, sec.Season, sec.Year
ORDER BY sec.Year, sec.Season, c.CourseCode;

-- Query 4
-- Calculate the average grade for a specific section.
-- (Assumes grade_value is numeric or can be cast)

SELECT 
    sec.CRN,
    AVG(g.GradeValue) AS AverageGrade
FROM Section sec
JOIN Enrollment e
    ON sec.CRN = e.CRN
JOIN Grade g
    ON g.StudentID = e.StudentID
   AND g.CRN = e.CRN
WHERE sec.CRN = 5006
GROUP BY sec.CRN;
