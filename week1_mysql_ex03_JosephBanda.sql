-- Selecting the EduTrack SA database
USE edutrack_sa;


-- INNER JOIN enrolment list joining trainees, enrolments, and courses
SELECT trainees.first_name, trainees.last_name, courses.course_name
FROM trainees
INNER JOIN enrolments ON trainees.trainee_id = enrolments.trainee_id
INNER JOIN courses ON enrolments.course_id = courses.course_id;

-- INNER JOIN course and facilitator name pairing
SELECT courses.course_name, facilitators.first_name, facilitators.last_name
FROM courses
INNER JOIN facilitators ON courses.facilitator_id = facilitators.facilitator_id;

-- LEFT JOIN full trainee list with course name 
SELECT trainees.first_name, trainees.last_name, courses.course_name
FROM trainees
LEFT JOIN enrolments ON trainees.trainee_id = enrolments.trainee_id
LEFT JOIN courses ON enrolments.course_id = courses.course_id;

-- RIGHT JOIN: full course list with trainee names, including courses with no trainees
SELECT courses.course_name, trainees.first_name, trainees.last_name
FROM trainees
RIGHT JOIN enrolments ON trainees.trainee_id = enrolments.trainee_id
RIGHT JOIN courses ON enrolments.course_id = courses.course_id;

-- UPDATING trainees province 
UPDATE trainees SET province = 'Free State' WHERE trainee_id = 3;

-- UPDATING enrolment status 
UPDATE enrolments SET status = 'Completed' WHERE enrolment_id = 1;

-- Deleting the oldest enrolment record
DELETE FROM enrolments ORDER BY enrolment_date ASC LIMIT 1;

-- Mini challenge: JOIN, WHERE, GROUP BY, HAVING, ORDER BY combined
SELECT courses.course_name, COUNT(*) AS enrolment_count
FROM courses
JOIN enrolments ON courses.course_id = enrolments.course_id
WHERE enrolments.status = 'Completed'
GROUP BY courses.course_id
HAVING COUNT(*) >= 1
ORDER BY enrolment_count DESC;
