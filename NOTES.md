Learning Notes.

# Project handoff

## What it is
Web app for a university department. Staff choose courses to teach each semester in seniority order
(HOD first, then by role, then join date). Each person locks a first choice (guaranteed), then gives
6 ranked backups (a junior's first choice beats a senior's backups). Practicals are linked to their
theory course. Each role has weekly contact-hour targets, which come from course points
(hours = CP x 2, configurable). Targets per semester: HOD 10, Professor 12, Associate 14, Assistant 16,
allowed up to +1 hour over, never under. The HOD is also the admin. Leftovers and flags go to the admin.
Dummy data only. Repo is private.

## My learning goals
I'm a first-year CS student (C#, C++, Python basics; MySQL Workbench and Oracle). I want to understand
and build this myself with guidance: explain why, give hints before answers, copy-paste only for
boilerplate. Goals: databases, Python backend, Azure hosting (student credits), Git, resume project.
Windows 11, VS Code, 2-3 hours a day.

## Done so far
- Git set up; repo pushed to GitHub (commits: schema.sql, notes).
- MySQL database `course_allocation` built with tables: staff, course, terms, offerings, allocation, choice.
- Dummy data loaded: 1 term (2027, semester 1), 7 staff, 10 courses (2 are practicals), 10 offerings.
- Learned: CREATE TABLE, keys, constraints, INSERT, JOIN, LEFT JOIN ... IS NULL.

## Table design
- staff(staff_id, full_name, designation, email, phone, username, password_hash, join_date, is_admin)
- course(course_id, course_name, course_points, practical_course_id)
- terms(term_id, year_number, semester_number, start_date, end_date, status)
- offerings(offering_id, course_id, term_id), unique (course_id, term_id)
- allocation(offering_id PK, staff_id, how_assigned)
- choice(staff_id, term_id, choice_rank 1-7, offering_id)

## Next steps
1. Run and understand the "available courses" LEFT JOIN query.
2. Python setup (virtual environment, MySQL connector), connect to the database.
3. Write the allocation rules as plain Python functions with tests.
4. Flask web app: login, pick screens, admin screen.
5. Deploy to Azure, write the README.