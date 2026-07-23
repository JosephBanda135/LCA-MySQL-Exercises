# LCA MySQL Exercises

This repository contains SQL exercises completed for the MySQL module at Life Choices Academy.
The exercises apply relational database design principles, normalisation (1NF, 2NF, 3NF), 
and SQL fundamentals using MySQL.

## Exercises

- week1_mysql_ex01: EduTrack SA database — a normalised database for a South African 
  online learning platform, including facilitators, courses, trainees, and enrolments tables.

## Exercise 3: Joins and DML

### Schema Overview
The edutrack_sa database has four tables:
- facilitators (facilitator_id )  facilitator details
- courses (course_id , facilitator_id )  each course belongs to one facilitator
- trainees (trainee_id )  trainee details
- enrolments (enrolment_id , trainee_id , course_id )  links trainees to courses

### Queries
- INNER JOIN: enrolment list (trainees + enrolments + courses)
- INNER JOIN: course and facilitator name pairing
- LEFT JOIN: full trainee list including trainees with no enrolment
- RIGHT JOIN: full course list including courses with no trainees
- UPDATE: changed a trainee's province
- UPDATE: changed an enrolment's status
- DELETE: removed the oldest enrolment record
- Mini challenge: combined JOIN, WHERE, GROUP BY, HAVING, and ORDER BY to count completed enrolments per course

