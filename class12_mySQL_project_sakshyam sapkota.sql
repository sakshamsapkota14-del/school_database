CREATE TABLE courses (
  course_id int(10) NOT NULL,
  course_name varchar(100) DEFAULT NULL,
  teacher_id int(10) DEFAULT NULL
) ;

INSERT INTO courses ( course_id, course_name, teacher_id) VALUES
(1, 'Computer ', 1),
(2, 'Mathematics', 2),
(3, 'Physics', 3),
(4, 'English', 4),
(5, 'Chemistry', 5),
(6, 'Nepali', 6);



CREATE TABLE enrollments (
  enrollment_id int(10) NOT NULL,
  student_id` int(10) DEFAULT NULL,
  course_id int(10) DEFAULT NULL,
  grade varchar(5) DEFAULT NULL
);


INSERT INTO enrollments (enrollment_id, student_id, course_id, grade) VALUES
(1, 1, 1, 'A+'),
(2, 1, 2, 'B+'),
(3, 2, 1, 'A'),
(4, 2, 6, 'A+'),
(5, 3, 3, 'B+'),
(6, 3, 4, 'C+'),
(7, 4, 2, 'A'),
(8, 4, 5, 'D+'),
(9, 5, 1, 'A+');



CREATE TABLE students (
  student_id int(10) NOT NULL,
  name varchar(50) DEFAULT NULL,
  gender varchar(10) DEFAULT NULL,
  phone varchar(15) DEFAULT NULL,
  address varchar(50) DEFAULT NULL
) ;



INSERT INTO students (student_id, name, gender, phone, address) VALUES
(1, 'Prajwal Humagain', 'Male', 9863826463, 'Panauti'),
(2, 'Akriti Tamang ', 'Female', 9873473728, 'Banepa'),
(3, 'Aryan lama', 'Male', 9736728488, 'panauti'),
(4, 'Sankalpa Timlasina', 'Male', 9848274624, 'Dhulikhel'),
(5, 'Sita humagain', 'Female', 9855555555, 'Budol');



CREATE TABLE teachers (
  teacher_id int(10) NOT NULL,
  name varchar(50) DEFAULT NULL,
  subject varchar(50) DEFAULT NULL
) ;



INSERT INTO teachers (teacher_id, name, subject) VALUES
(1, 'Rav chettri', 'Computer'),
(2, 'Santosh Khatiwoda', 'Math'),
(3, 'Prakash Shrestha', 'Physics'),
(4, 'Purna timlasina', 'English'),
(5, 'Anisha Banjara', 'Chemistry'),
(6, 'Pashuram Adhikari', 'Nepali');


ALTER TABLE courses
  ADD PRIMARY KEY ('course_id'),
  ADD KEY teacher_id ('teacher_id');


ALTER TABLE enrollments
  ADD PRIMARY KEY (enrollment_id),
  ADD KEY student_id (student_id),
  ADD KEY course_id (course_id);


ALTER TABLE students
  ADD PRIMARY KEY (student_id);


ALTER TABLE teachers
  ADD PRIMARY KEY (teacher_id);



ALTER TABLE courses
  MODIFY course_id int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;


ALTER TABLE enrollments
  MODIFY enrollment_id int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;


ALTER TABLE students
  MODIFY student_id int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;


ALTER TABLE teachers
  MODIFY teacher_id int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;


ALTER TABLE courses
  ADD CONSTRAINT
courses_ibfk_1 FOREIGN KEY (teacher_id) REFERENCES `
teachers (teacher_id);


ALTER TABLE enrollments
  ADD CONSTRAINT enrollments_ibfk_1 FOREIGN KEY (student_id) REFERENCES students (student_id),
  ADD CONSTRAINT 
enrollments_ibfk_2
 FOREIGN KEY (course_id) REFERENCES courses (course_id);