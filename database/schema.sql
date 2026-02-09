-- SERIAL = auto-incrementing integer
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,	
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INTEGER CHECK (age BETWEEN 0 AND 150),
    gender VARCHAR(1) CHECK (gender IN ('M','F','O')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE mood_master (
    mood_id SERIAL PRIMARY KEY,
    mood_name VARCHAR(30) UNIQUE NOT NULL
);

-- With ON DELETE CASCADE — it deletes entire rows, not just the user_id value.
-- If a row in users is deleted → delete all rows in mood_logs that reference that user.
CREATE TABLE mood_logs (
    mood_log_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    mood_id INTEGER NOT NULL,
    mood_level INTEGER CHECK (mood_level BETWEEN 1 AND 5),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_mood_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_mood_type
        FOREIGN KEY (mood_id) REFERENCES mood_master(mood_id)
);

CREATE TABLE activity_master (
    activity_id SERIAL PRIMARY KEY,
    activity_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE activity_logs (
    activity_log_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    activity_id INTEGER NOT NULL,
    activity_duration INTEGER, -- in minutes
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_activity_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_activity_type
        FOREIGN KEY (activity_id) REFERENCES activity_master(activity_id)
);

CREATE TABLE notes (
    note_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    note_content TEXT NOT NULL, -- not null because if no text is written then row is not created in the first place
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_note_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE
);