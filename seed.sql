INSERT INTO terms (year_number, semester_number, start_date, end_date)
VALUES (2027, 1, '2027-03-01', '2027-06-11');

INSERT INTO staff (full_name, designation, email, phone, username, password_hash, join_date, is_admin)
VALUES
('Dr. Arjun Rao',    'Professor',           'rao@example.com',    '9000000001', 'arao',    'placeholder', '2008-07-01', TRUE),
('Dr. Meera Iyer',   'Professor',           'iyer@example.com',   '9000000002', 'miyer',   'placeholder', '2011-01-15', FALSE),
('Dr. Kavita Menon', 'Associate Professor', 'menon@example.com',  '9000000003', 'kmenon',  'placeholder', '2014-08-01', FALSE),
('Dr. Rohan Das',    'Assistant Professor', 'das@example.com',    '9000000004', 'rdas',    'placeholder', '2016-06-10', FALSE),
('Dr. Sana Khan',    'Assistant Professor', 'khan@example.com',   '9000000005', 'skhan',   'placeholder', '2018-07-20', FALSE),
('Mr. Vikram Nair',  'Assistant Professor', 'nair@example.com',   '9000000006', 'vnair',   'placeholder', '2020-02-03', FALSE),
('Ms. Anita Joseph', 'Assistant Professor', 'joseph@example.com', '9000000007', 'ajoseph', 'placeholder', '2022-09-12', FALSE);

INSERT INTO course (course_id, course_name, course_points, practical_course_id)
VALUES
('SIT102P', 'Introduction to Programming (Practical)', 1, NULL),
('SIT232P', 'Object Oriented Development (Practical)', 1, NULL);

INSERT INTO course (course_id, course_name, course_points, practical_course_id)
VALUES
('SIT102', 'Introduction to Programming', 3, 'SIT102P'),
('SIT232', 'Object Oriented Development', 3, 'SIT232P'),
('SIT103', 'Database Fundamentals', 3, NULL),
('SIT111', 'Computer Systems', 3, NULL),
('SIT112', 'Introduction To Data Science And Artificial Intelligence', 3, NULL),
('SIT192', 'Discrete Mathematics', 3, NULL),
('SIT202', 'Computer Networks and Communication', 3, NULL),
('SIT292', 'Linear Algebra for Data Analysis', 3, NULL);

INSERT INTO offerings (course_id, term_id)
SELECT course_id, 1 FROM course;