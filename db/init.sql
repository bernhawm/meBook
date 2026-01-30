-- ===============================
-- EXTENSIONS
-- ===============================
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ===============================
-- USERS
-- ===============================
CREATE TABLE users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,

    display_name VARCHAR(100),
    bio TEXT,
    avatar_url TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ===============================
-- BOOKS
-- ===============================
CREATE TABLE books (
    book_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    title TEXT NOT NULL,
    subtitle TEXT,
    description TEXT,

    isbn_10 VARCHAR(10),
    isbn_13 VARCHAR(13),

    published_date DATE,
    page_count INT,
    language VARCHAR(10),

    cover_image_url TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ===============================
-- AUTHORS
-- ===============================
CREATE TABLE authors (
    author_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    bio TEXT
);

CREATE TABLE book_authors (
    book_id UUID REFERENCES books(book_id) ON DELETE CASCADE,
    author_id UUID REFERENCES authors(author_id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, author_id)
);

-- ===============================
-- GENRES
-- ===============================
CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE book_genres (
    book_id UUID REFERENCES books(book_id) ON DELETE CASCADE,
    genre_id INT REFERENCES genres(genre_id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, genre_id)
);

-- ===============================
-- USER ↔ BOOK RELATIONSHIP
-- ===============================
CREATE TABLE user_books (
    user_book_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID REFERENCES users(user_id) ON DELETE CASCADE,
    book_id UUID REFERENCES books(book_id) ON DELETE CASCADE,

    status VARCHAR(20) CHECK (
        status IN ('want_to_read', 'reading', 'finished', 'abandoned')
    ),

    rating INT CHECK (rating BETWEEN 1 AND 5),
    review TEXT,

    started_at DATE,
    finished_at DATE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (user_id, book_id)
);

-- ===============================
-- READING SESSIONS
-- ===============================
CREATE TABLE reading_sessions (
    session_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID REFERENCES users(user_id) ON DELETE CASCADE,
    book_id UUID REFERENCES books(book_id) ON DELETE CASCADE,

    pages_read INT NOT NULL,
    session_date DATE DEFAULT CURRENT_DATE
);

-- ===============================
-- SHELVES
-- ===============================
CREATE TABLE shelves (
    shelf_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(user_id) ON DELETE CASCADE,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE shelf_books (
    shelf_id UUID REFERENCES shelves(shelf_id) ON DELETE CASCADE,
    book_id UUID REFERENCES books(book_id) ON DELETE CASCADE,
    PRIMARY KEY (shelf_id, book_id)
);

-- ===============================
-- SOCIAL FOLLOWS
-- ===============================
CREATE TABLE user_follows (
    follower_id UUID REFERENCES users(user_id) ON DELETE CASCADE,
    following_id UUID REFERENCES users(user_id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (follower_id, following_id)
);

-- ===============================
-- ACTIVITY FEED
-- ===============================
CREATE TABLE activities (
    activity_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID REFERENCES users(user_id) ON DELETE CASCADE,
    book_id UUID REFERENCES books(book_id),

    type VARCHAR(50),
    payload JSONB,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ===============================
-- INDEXES (PERFORMANCE)
-- ===============================
CREATE INDEX idx_user_books_user ON user_books(user_id);
CREATE INDEX idx_user_books_book ON user_books(book_id);
CREATE INDEX idx_reading_sessions_user ON reading_sessions(user_id);
CREATE INDEX idx_activities_user ON activities(user_id);
