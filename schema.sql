-- 1. ساخت پایگاه داده
CREATE DATABASE LibraryDB
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE LibraryDB;

-- 2. جدول دسته‌بندی موضوعی کتاب‌ها
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

-- 3. جدول نویسندگان
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);

-- 4. جدول اعضای کتابخانه
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    phone VARCHAR(20),
    joined_at DATE NOT NULL
);

-- 5. جدول کتاب‌ها
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    publish_year INT,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id) ON DELETE SET NULL
);

-- 6. جدول رابطه کتاب‌ها و نویسندگان (چند به چند)
CREATE TABLE Book_Authors (
    book_id INT NOT NULL,
    author_id INT NOT NULL,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id) ON DELETE CASCADE
);

-- 7. جدول امانت‌دهی کتاب
CREATE TABLE Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- داده‌های تستی
INSERT INTO Categories (category_name) VALUES ('رمان'), ('علمی'), ('تاریخی');
INSERT INTO Authors (first_name, last_name) VALUES ('صادق', 'هدایت'), ('محمود', 'دولت‌آبادی');
INSERT INTO Members (full_name, phone, joined_at) VALUES ('علی رضایی', '09120000000', '2026-12-18');
INSERT INTO Books (title, isbn, publish_year, category_id) VALUES ('بوف کور', '9786000000001', 1937, 1);
INSERT INTO Book_Authors (book_id, author_id) VALUES (1, 1);
INSERT INTO Loans (member_id, book_id, loan_date, due_date) VALUES (1, 1, '2026-12-18', '2026-12-28');
