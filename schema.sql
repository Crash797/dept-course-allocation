SELECT VERSION();

CREATE DATABASE course_allocation;
USE course_allocation;

CREATE TABLE staff (
    staff_id       INT AUTO_INCREMENT PRIMARY KEY,
    full_name      VARCHAR(100) NOT NULL,
    designation    ENUM('Professor','Associate Professor','Assistant Professor') NOT NULL,
    email          VARCHAR(255) NOT NULL UNIQUE,
    phone          VARCHAR(20),
    username       VARCHAR(50)  NOT NULL UNIQUE,
    password_hash  VARCHAR(255) NOT NULL,
    join_date      DATE         NOT NULL,
    is_admin       BOOLEAN      NOT NULL DEFAULT FALSE
);

CREATE TABLE course ( 
	course_id  	   			VARCHAR (10) PRIMARY KEY,
    course_name    			VARCHAR (100) NOT NULL,
    course_points  			INT NOT NULL CHECK (course_points > 0),
    practical_course_id 	VARCHAR (10) NULL,
    FOREIGN KEY (practical_course_id) REFERENCES course(course_id) 
);

CREATE TABLE terms (
    term_id          INT AUTO_INCREMENT PRIMARY KEY,
    year_number      INT NOT NULL,
    semester_number  INT NOT NULL CHECK (semester_number IN (1, 2)),
    start_date       DATE NOT NULL,
    end_date         DATE NOT NULL,
    status           ENUM('upcoming','picking','allocated') NOT NULL DEFAULT 'upcoming',
    UNIQUE (year_number, semester_number),
    CHECK (end_date > start_date)
);

CREATE TABLE offerings (
	offering_id 	INT AUTO_INCREMENT PRIMARY KEY,
    course_id 		VARCHAR (10) NOT NULL,
    term_id 		INT NOT NULL,
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    FOREIGN KEY (term_id) REFERENCES terms(term_id),
    UNIQUE (course_id, term_id)
    );

CREATE TABLE allocation (
    offering_id   INT  PRIMARY KEY,
    staff_id      INT  NOT NULL,
    how_assigned  ENUM('first_choice','backup','random','admin') NOT NULL,
    FOREIGN KEY (offering_id) REFERENCES offerings(offering_id),
    FOREIGN KEY (staff_id)    REFERENCES staff(staff_id)
);

CREATE TABLE choice (
    staff_id     INT NOT NULL,
    term_id      INT NOT NULL,
    choice_rank  TINYINT  NOT NULL CHECK (choice_rank BETWEEN 1 AND 7),
    offering_id  INT NOT NULL,
    PRIMARY KEY (staff_id, term_id, choice_rank),
    UNIQUE (staff_id, term_id, offering_id),
    FOREIGN KEY (staff_id)    REFERENCES staff(staff_id),
    FOREIGN KEY (term_id)     REFERENCES terms(term_id),
    FOREIGN KEY (offering_id) REFERENCES offerings(offering_id)
);




