-- Insert Dummy Data for PayLearn Platform
-- Note: Passwords should be properly hashed in a real application.
-- Here we use plain text for simplicity.

-- 1. Insert Users (5 total: 2 teachers, 3 students)
INSERT INTO users (fullname, email, password, status, roles) VALUES
('Budi Doremi', 'budi.teacher@example.com', 'hashed_password_1', 'active', 'teacher'),
('Cindy Asmara', 'cindy.teacher@example.com', 'hashed_password_2', 'active', 'teacher'),
('Eka Cahyono', 'eka.student@example.com', 'hashed_password_3', 'active', 'student'),
('Fajar Nugraha', 'fajar.student@example.com', 'hashed_password_4', 'active', 'student'),
('Gita Wulandari', 'gita.student@example.com', 'hashed_password_5', 'inactive', 'student');

-- 2. Insert Teachers (linking to user_id 1 and 2)
INSERT INTO teachers (user_id, expertise, bio) VALUES
(1, 'PostgreSQL & Database Design', '10 years of experience in data engineering and backend development.'),
(2, 'Frontend Development with React', 'Passionate about creating beautiful and interactive user interfaces.');

-- 3. Insert Courses (3 by Budi, 2 by Cindy)
INSERT INTO courses (teacher_id, title, description, price) VALUES
(1, 'Mastering PostgreSQL for Beginners', 'Learn everything you need to know to get started with PostgreSQL.', 300000),
(1, 'Advanced SQL Querying', 'Take your SQL skills to the next level with advanced joins and window functions.', 450000),
(1, 'Database Design Principles', 'A comprehensive guide to designing robust and scalable database schemas.', 400000),
(2, 'React Hooks Deep Dive', 'Understand the power of React Hooks to manage state and side effects.', 350000),
(2, 'Building a Modern Web App with Next.js', 'From setup to deployment, build a full-stack application with Next.js and React.', 500000);

-- 4. Insert Enrollments (students enrolling in courses)
INSERT INTO enrollments (user_id, course_id, enroll) VALUES
(3, 1, 'progress'),  -- Eka enrolls in PostgreSQL for Beginners
(3, 2, 'progress'),  -- Eka enrolls in Advanced SQL
(4, 4, 'completed'), -- Fajar enrolls and completes React Hooks
(4, 5, 'progress'),  -- Fajar enrolls in Next.js
(5, 1, 'progress');  -- Gita enrolls in PostgreSQL for Beginners

-- 5. Insert Sections for one course (Mastering PostgreSQL, course_id=1)
INSERT INTO sections (course_id, title, "order") VALUES
(1, 'Introduction to Databases', 1),
(1, 'Basic SQL Commands', 2),
(1, 'Data Types and Constraints', 3),
(1, 'Joining Tables', 4),
(1, 'Final Project', 5);

-- 6. Insert Lessons for one section (Basic SQL Commands, section_id=2)
INSERT INTO lessons (section_id, title, content_type, "order") VALUES
(2, 'The SELECT Statement', 'video', 1),
(2, 'Filtering with WHERE', 'video', 2),
(2, 'Sorting with ORDER BY', 'video', 3),
(2, 'Practice Exercise: Filtering Data', 'exercise', 4),
(2, 'Quiz on Basic SQL', 'exercise', 5);

-- 7. Insert Video Lesson details for the lessons above
INSERT INTO video_lessons (lesson_id, video_url, duration) VALUES
(1, 'https://example.com/videos/select.mp4', 600), -- 10 minutes
(2, 'https://example.com/videos/where.mp4', 720),  -- 12 minutes
(3, 'https://example.com/videos/orderby.mp4', 480); -- 8 minutes

-- 8. Insert an Exercise for lesson_id 4
INSERT INTO exercises (lesson_id, description) VALUES
(4, 'Write queries to select specific customers from the sample database.');

-- 9. Insert questions for that exercise (exercise_id=1)
INSERT INTO exercise_questions (exercise_id, question_text, "order") VALUES
(1, 'Which keyword is used to filter results?', 1),
(1, 'How do you sort results in descending order?', 2),
(1, 'Which operator checks for equality?', 3),
(1, 'What clause limits the number of returned rows?', 4),
(1, 'True or False: SQL keywords are case-sensitive.', 5);

-- 10. Insert options for the first question (question_id=1)
INSERT INTO exercise_options (question_id, option_text, is_correct) VALUES
(1, 'FILTER', FALSE),
(1, 'WHERE', TRUE),
(1, 'SELECT', FALSE),
(1, 'SORT', FALSE);

-- You can continue adding more options for other questions here...

-- 11. Insert an Order for a student (Eka, user_id=3)
-- Assume Eka buys the Advanced SQL and DB Design courses
INSERT INTO orders (user_id, total_amount, status) VALUES
(3, 850000, 'success');

-- 12. Insert Order Items for that order (order_id=1)
INSERT INTO order_items (order_id, course_id, price) VALUES
(1, 2, 450000),
(1, 3, 400000);

-- 13. Insert Payment for that order
INSERT INTO payments (order_id, payment_method, amount, status, transaction_id) VALUES
(1, 'Credit Card', 850000, 'paid', 'txn_12345ABC');

-- Repeat for another order...
INSERT INTO orders (user_id, total_amount, status) VALUES
(4, 500000, 'success');
INSERT INTO order_items (order_id, course_id, price) VALUES
(2, 5, 500000);
INSERT INTO payments (order_id, payment_method, amount, status, transaction_id) VALUES
(2, 'Bank Transfer', 500000, 'paid', 'txn_67890DEF');
