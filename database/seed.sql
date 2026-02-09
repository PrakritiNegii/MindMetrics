INSERT INTO users (username, email, age, gender)
VALUES
('prakriti', 'prakriti@test.com', 20, 'F'),
('rahul', 'rahul@test.com', 22, 'M');

SELECT * FROM users


INSERT INTO mood_master (mood_name)
VALUES
('Happy'),
('Sad'),
('Anxious'),
('Calm'),
('Stressed');

SELECT * FROM mood_master


INSERT INTO activity_master (activity_name)
VALUES
('Studying'),
('Exercise'),
('Music'),
('Sleeping'),
('Social Media');

SELECT * FROM activity_master


INSERT INTO mood_logs (user_id, mood_id, mood_level)
VALUES
(1, 1, 4),  -- prakriti happy
(1, 3, 2),  -- prakriti anxious
(2, 5, 3);  -- rahul stressed

SELECT * FROM mood_logs



INSERT INTO activity_logs (user_id, activity_id, activity_duration)
VALUES
(1, 1, 120),
(1, 3, 45),
(2, 5, 90);

SELECT * FROM activity_logs



INSERT INTO notes (user_id, note_content)
VALUES
(1, 'Felt anxious before presentation but it went okay.'),
(2, 'Too much phone usage today.');


SELECT * FROM notes




-- User mood history
SELECT u.username, m.mood_name, ml.mood_level, ml.created_at
FROM mood_logs ml
JOIN users u ON ml.user_id = u.user_id
JOIN mood_master m ON ml.mood_id = m.mood_id;



-- Activity summary
SELECT u.username, a.activity_name, al.activity_duration
FROM activity_logs al
JOIN users u ON al.user_id = u.user_id
JOIN activity_master a ON al.activity_id = a.activity_id;


-- Delete user test (cascade check)
DELETE FROM users WHERE user_id = 2;

SELECT * FROM users;
SELECT * FROM mood_logs;