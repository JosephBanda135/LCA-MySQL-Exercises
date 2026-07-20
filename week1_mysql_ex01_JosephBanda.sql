-- Create the EduTrack SA database if it does not already exist 
CREATE DATABASE IF NOT EXISTS edutrack_sa;
-- Selecting edutrack_sa as the database
USE edutrack_sa;

-- Creating the facilitators table  
CREATE TABLE facilitators (
facilitator_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
phone VARCHAR(20)
);

-- Create the courses table and link each course to a facilitator
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    duration_weeks INT NOT NULL,
    facilitator_id INT NOT NULL,
    FOREIGN KEY (facilitator_id)
        REFERENCES facilitators(facilitator_id)
);


--  Create the trainees table
CREATE TABLE trainees (
    trainee_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    province VARCHAR(50) NOT NULL
);

-- Create the enrolments table to connect trainees and courses
CREATE TABLE enrolments (
    enrolment_id INT PRIMARY KEY AUTO_INCREMENT,
    trainee_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolment_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (trainee_id)
        REFERENCES trainees(trainee_id),
    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);

-- Inserting  four South African facilitators into the facilitators table
INSERT INTO facilitators
    (first_name, last_name, email, phone)
VALUES
    ('Sipho', 'Dlamini', 'sipho.dlamini@edutrack.co.za', '0821234567'),
    ('Lerato', 'Mokoena', 'lerato.mokoena@edutrack.co.za', '0832345678'),
    ('Ayesha', 'Khan', 'ayesha.khan@edutrack.co.za', '0843456789'),
    ('Thabo', 'Ndlovu', 'thabo.ndlovu@edutrack.co.za', '0724567890');
    
    --  Verify that facilitator records were inserted correctly
SELECT * FROM facilitators;

-- Insert four courses linked to existing facilitators
INSERT INTO courses
    (course_name, duration_weeks, facilitator_id)
VALUES
    ('Web Development', 12, 1),
    ('Database Fundamentals', 8, 2),
    ('JavaScript Programming', 10, 3),
    ('Digital Marketing', 6, 4);
    
    -- Verify that course records were inserted correctly
SELECT * FROM courses;

--  Inserting four South African trainees into the trainees table
INSERT INTO trainees
    (first_name, last_name, email, province)
VALUES
    ('Ayanda', 'Ndlovu', 'ayanda.ndlovu@gmail.com', 'Gauteng'),
    ('Kabelo', 'Mokoena', 'kabelo.mokoena@gmail.com', 'Western Cape'),
    ('Zanele', 'Khumalo', 'zanele.khumalo@gmail.com', 'KwaZulu-Natal'),
    ('Ruan', 'Jacobs', 'ruan.jacobs@gmail.com', 'Limpopo');
    
    -- Verify that trainee records were inserted correctly
SELECT * FROM trainees;

-- Insert four enrolments connecting trainees to courses
INSERT INTO enrolments
    (trainee_id, course_id, enrolment_date, status)
VALUES
    (1, 1, '2026-07-01', 'Active'),
    (2, 2, '2026-06-15', 'Completed'),
    (3, 3, '2026-07-10', 'Active'),
    (4, 4, '2026-05-20', 'Withdrawn');
    
    -- Verify all records in the enrolments table
    SELECT * FROM enrolments;