CREATE DATABASE IF NOT EXISTS library_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE library_db;

-- 1. ROLE
CREATE TABLE ROLE (
    role_id     VARCHAR(20) PRIMARY KEY,
    role_name   VARCHAR(50) NOT NULL UNIQUE
);

-- 2. USERS
CREATE TABLE USERS (
    user_id        VARCHAR(20)  PRIMARY KEY,
    role_id        VARCHAR(20)  NOT NULL,
    member_code    VARCHAR(20)  UNIQUE,
    username       VARCHAR(20)  NOT NULL UNIQUE,
    full_name      VARCHAR(50)  NOT NULL,
    phone_Number   VARCHAR(20),
    password_hash  VARCHAR(255) NOT NULL,
    email          VARCHAR(254) NOT NULL UNIQUE,
    address        TEXT,
    created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_users_role
        FOREIGN KEY (role_id) REFERENCES ROLE(role_id)
);

-- 3. BOOKS
CREATE TABLE BOOKS (
    book_id           VARCHAR(20)  PRIMARY KEY,
    isbn              VARCHAR(30)  UNIQUE,
    category          VARCHAR(30),
    book_name         VARCHAR(150) NOT NULL,
    cover_image       VARCHAR(255),
    author_name       VARCHAR(50),
    description       TEXT,
    publication_year  INT,
    status            ENUM('ACTIVE', 'INACTIVE') NOT NULL DEFAULT 'ACTIVE',
    created_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_at         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 4. BOOKCOPY
CREATE TABLE BOOKCOPY (
    copy_id      VARCHAR(20) PRIMARY KEY,
    book_id      VARCHAR(20) NOT NULL,
    copy_status  ENUM('AVAILABLE', 'RESERVED', 'BORROWED', 'LOST', 'DAMAGED')
                 NOT NULL DEFAULT 'AVAILABLE',
    created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_bookcopy_books
        FOREIGN KEY (book_id) REFERENCES BOOKS(book_id)
);

-- 5. RESERVATION 
CREATE TABLE RESERVATION (
    reservation_id      VARCHAR(20) PRIMARY KEY,
    user_id             VARCHAR(20) NOT NULL,
    copy_id             VARCHAR(20) NOT NULL,
    reservation_status  ENUM('PENDING', 'READY', 'COMPLETED', 'CANCELLED')
                        NOT NULL DEFAULT 'PENDING',
    reserved_at         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ready_at            DATETIME,
    completed_at        DATETIME,
    cancelled_at        DATETIME,
    CONSTRAINT fk_reservation_users
        FOREIGN KEY (user_id) REFERENCES USERS(user_id),
    CONSTRAINT fk_reservation_bookcopy
        FOREIGN KEY (copy_id) REFERENCES BOOKCOPY(copy_id)
);

-- 6. BORROW_RECORDS
CREATE TABLE BORROW_RECORDS (
    record_id       VARCHAR(20) PRIMARY KEY,
    user_id         VARCHAR(20) NOT NULL,
    copy_id         VARCHAR(20) NOT NULL,
    reservation_id  VARCHAR(20) NULL UNIQUE,  
    borrow_date     DATE NOT NULL,
    due_date        DATE NOT NULL,
    return_date     DATE,
    status          ENUM('BORROWING', 'RETURNED', 'OVERDUE', 'LOST')
                    NOT NULL DEFAULT 'BORROWING',
    created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_borrow_users
        FOREIGN KEY (user_id) REFERENCES USERS(user_id),
    CONSTRAINT fk_borrow_bookcopy
        FOREIGN KEY (copy_id) REFERENCES BOOKCOPY(copy_id),
    CONSTRAINT fk_borrow_reservation
        FOREIGN KEY (reservation_id) REFERENCES RESERVATION(reservation_id)
);





