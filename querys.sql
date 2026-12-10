use university;

-- 1. DATA RETRIEVAL
SELECT * FROM student;
SELECT * FROM instructors;
SELECT * FROM courses;
SELECT * FROM enrollment;

-- 2. FILTERING DATA
SELECT * FROM courses WHERE Credits = '3 ECTS';
SELECT * FROM enrollment WHERE Year = 2026 AND Campus = 'Main Campus';

-- 3. CONDITIONAL FILTERING
SELECT * FROM student  WHERE Phone_Number LIKE '49%';
SELECT * FROM courses WHERE Credits BETWEEN '2 ECTS' AND '4 ECTS';

-- 4. SORTING AND ORDERING DATA
SELECT * FROM student ORDER BY Last_Name ASC;
SELECT * FROM instructors ORDER BY Title ASC, Instructor_Email DESC;

-- 5. AGGREGATE FUNCTIONS
SELECT COUNT(First_Name) AS Number_of_Students FROM student;
SELECT MAX(Date_Of_Birth) AS Latest_Date FROM student;
SELECT COUNT(DISTINCT Campus) FROM enrollment;

-- 6. STRING FUNCTIONS
SELECT UPPER(Instructor_Email) FROM instructors;
SELECT CONCAT(First_Name , ' ' , Last_Name) AS Full_Name FROM student;

-- 7. DATE TIME FUNCTIONS
SELECT YEAR(Date_Of_Birth) AS Year FROM student;

-- 8. CONDITIONAL EXPRESSIONS 
SELECT Credits, IF(Credits > 3, 'High','Low') AS Credit_Type FROM courses;

-- 9. GROUPING AND FILTERING DATA
SELECT Credits, COUNT(*) FROM Courses GROUP BY Credits HAVING Credits > '2 ECTS';

-- 10. JOIN OPERATIONS 
SELECT student.First_Name, student.Last_Name, student.Student_Email, Term, Year, Campus FROM enrollment
INNER JOIN student
ON student.Student_ID = enrollment.Student_ID;

-- 11. DATA MANIPULATION
UPDATE enrollment SET Year = 2026 WHERE Student_ID = 102;
DELETE FROM enrollment WHERE Student_ID = 104;
