-- Create the database
CREATE DATABASE student_records_db;

-- Use the database
USE student_records_db;

------------------------------------------------------------
-- Create tables with proper structure and constraints
------------------------------------------------------------

-- Table: Students
CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(15),
    address VARCHAR(150),
    enrollment_date DATE NOT NULL
);

-- Table: Departments
CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    head_of_department VARCHAR(100)
);

-- Table: Courses
CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(10) UNIQUE NOT NULL,
    credit_hours INT NOT NULL,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Table: Instructors
CREATE TABLE Instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(15),
    hire_date DATE NOT NULL,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Table: Enrollments (Many-to-Many between Students and Courses)
CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    UNIQUE (student_id, course_id)
);

-- Table: ClassSchedules
CREATE TABLE ClassSchedules (
    schedule_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    instructor_id INT NOT NULL,
    class_day ENUM('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday') NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);

------------------------------------------------------------
-- ✅ RELATIONSHIP SUMMARY
------------------------------------------------------------
-- Students ↔ Enrollments → Courses  (Many-to-Many)
-- Departments ↔ Courses              (One-to-Many)
-- Departments ↔ Instructors          (One-to-Many)
-- Courses ↔ ClassSchedules           (One-to-Many)
-- Instructors ↔ ClassSchedules       (One-to-Many)

------------------------------------------------------------
-- Example Data Inserts (Optional)
------------------------------------------------------------
INSERT INTO Departments (department_name, head_of_department)
VALUES ('Computer Science', 'Dr. Alice Muthoni'),
       ('Business Administration', 'Dr. Peter Kamau');

INSERT INTO Students (first_name, last_name, date_of_birth, gender, email, phone_number, address, enrollment_date)
VALUES ('John', 'Doe', '2003-04-12', 'Male', 'john.doe@example.com', '0712345678', 'Nairobi, Kenya', '2022-09-01'),
       ('Mary', 'Wanjiku', '2002-11-05', 'Female', 'mary.wanjiku@example.com', '0799123456', 'Mombasa, Kenya', '2022-09-01');

INSERT INTO Courses (course_name, course_code, credit_hours, department_id)
VALUES ('Database Systems', 'CS101', 3, 1),
       ('Software Engineering', 'CS201', 3, 1),
       ('Business Management', 'BA101', 3, 2);

INSERT INTO Instructors (first_name, last_name, email, phone_number, hire_date, department_id)
VALUES ('David', 'Otieno', 'david.otieno@university.edu', '0700111222', '2019-01-15', 1),
       ('Grace', 'Mwangi', 'grace.mwangi@university.edu', '0700222333', '2020-03-20', 2);

INSERT INTO Enrollments (student_id, course_id, enrollment_date, grade)
VALUES (1, 1, '2022-09-05', 'A'),
       (1, 2, '2022-09-05', 'B'),
       (2, 3, '2022-09-06', 'A');

INSERT INTO ClassSchedules (course_id, instructor_id, class_day, start_time, end_time)
VALUES (1, 1, 'Monday', '09:00:00', '11:00:00'),
       (2, 1, 'Wednesday', '10:00:00', '12:00:00'),
       (3, 2, 'Friday', '08:00:00', '10:00:00');
