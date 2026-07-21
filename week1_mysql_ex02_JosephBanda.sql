-- Selecting the EduTrack SA database 
USE edutrack_sa;
-- Sorting Trainees by last_name
SELECT * FROM trainees ORDER BY last_name ASC;

-- Sorting courses by duration 
SELECT * FROM courses ORDER BY duration_weeks DESC; 

-- Sorting the 3 most recently enrolled records 
SELECT * FROM enrolments ORDER BY enrolment_date DESC LIMIT 3;

-- Filtering Trainees by province 
SELECT * FROM trainees WHERE province = 'Western Cape' ; 

-- Filtering Trainees by first_names starting with 'A'
SELECT * FROM trainees WHERE first_name LIKE 'A%';

-- Filtering courses by duration 
SELECT * FROM courses WHERE duration_weeks >8;

-- Filtering enrolments by status 
SELECT * FROM enrolments WHERE status = 'active' ;

-- Aggregate total trainee count 
SELECT COUNT(*) FROM trainees;

-- Aggregate average course duration
SELECT AVG(duration_weeks) FROM courses;

-- Aggregate maximum course duration 
SELECT MAX(duration_weeks) FROM courses;

-- Aggregate enrolment count per course 
SELECT course_id , COUNT(*) FROM enrolments GROUP BY course_id;

-- Grouping trainee count per province
SELECT province, COUNT(*) FROM trainees GROUP BY province;

-- Grouping: provinces with more than one trainee
SELECT province, COUNT(*) FROM trainees GROUP BY province HAVING COUNT(*) > 1;
