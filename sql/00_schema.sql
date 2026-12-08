CREATE DATABASE library_project;
\connect library_project

BEGIN;

CREATE TABLE authors (
    author_id INTEGER PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    birth_date DATE,
    country VARCHAR(80)
);

CREATE TABLE publishers (
    publisher_id INTEGER PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    city VARCHAR(100),
    country VARCHAR(80)
);

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(500)
);

CREATE TABLE books (
    book_id INTEGER PRIMARY KEY,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(250) NOT NULL,
    publication_year INTEGER NOT NULL,
    language_code VARCHAR(10) NOT NULL,
    page_count INTEGER NOT NULL,
    publisher_id INTEGER NOT NULL,
    category_id INTEGER NOT NULL,
    CONSTRAINT chk_books_year
        CHECK (publication_year BETWEEN 1450 AND 2100),
    CONSTRAINT chk_books_pages
        CHECK (page_count > 0),
    CONSTRAINT fk_books_publisher
        FOREIGN KEY (publisher_id)
        REFERENCES publishers (publisher_id),
    CONSTRAINT fk_books_category
        FOREIGN KEY (category_id)
        REFERENCES categories (category_id)
);

CREATE TABLE book_authors (
    book_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    author_order SMALLINT NOT NULL,
    CONSTRAINT pk_book_authors
        PRIMARY KEY (book_id, author_id),
    CONSTRAINT uq_book_authors_order
        UNIQUE (book_id, author_order),
    CONSTRAINT chk_book_authors_order
        CHECK (author_order > 0),
    CONSTRAINT fk_book_authors_book
        FOREIGN KEY (book_id)
        REFERENCES books (book_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_book_authors_author
        FOREIGN KEY (author_id)
        REFERENCES authors (author_id)
);

CREATE TABLE members (
    member_id INTEGER PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(30) NOT NULL UNIQUE,
    join_date DATE NOT NULL,
    membership_status VARCHAR(20) NOT NULL,
    CONSTRAINT chk_members_status
        CHECK (membership_status IN ('active', 'suspended', 'expired'))
);

CREATE TABLE staff (
    staff_id INTEGER PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    job_title VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL
);

CREATE TABLE book_copies (
    copy_id INTEGER PRIMARY KEY,
    book_id INTEGER NOT NULL,
    inventory_code VARCHAR(40) NOT NULL UNIQUE,
    acquired_on DATE NOT NULL,
    condition_status VARCHAR(20) NOT NULL,
    availability_status VARCHAR(20) NOT NULL,
    CONSTRAINT chk_copies_condition
        CHECK (condition_status IN ('good', 'worn', 'damaged')),
    CONSTRAINT chk_copies_availability
        CHECK (
            availability_status IN (
                'available', 'loaned', 'reserved', 'maintenance'
            )
        ),
    CONSTRAINT fk_copies_book
        FOREIGN KEY (book_id)
        REFERENCES books (book_id)
);

CREATE TABLE loans (
    loan_id INTEGER PRIMARY KEY,
    copy_id INTEGER NOT NULL,
    member_id INTEGER NOT NULL,
    processed_by_staff_id INTEGER NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    returned_date DATE,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT chk_loans_due_date
        CHECK (due_date >= loan_date),
    CONSTRAINT chk_loans_returned_date
        CHECK (returned_date IS NULL OR returned_date >= loan_date),
    CONSTRAINT chk_loans_status
        CHECK (status IN ('active', 'returned', 'overdue', 'lost')),
    CONSTRAINT fk_loans_copy
        FOREIGN KEY (copy_id)
        REFERENCES book_copies (copy_id),
    CONSTRAINT fk_loans_member
        FOREIGN KEY (member_id)
        REFERENCES members (member_id),
    CONSTRAINT fk_loans_staff
        FOREIGN KEY (processed_by_staff_id)
        REFERENCES staff (staff_id)
);

CREATE TABLE reservations (
    reservation_id INTEGER PRIMARY KEY,
    book_id INTEGER NOT NULL,
    member_id INTEGER NOT NULL,
    reservation_date TIMESTAMP NOT NULL,
    status VARCHAR(20) NOT NULL,
    fulfilled_at TIMESTAMP,
    CONSTRAINT chk_reservations_status
        CHECK (status IN ('queued', 'fulfilled', 'cancelled', 'expired')),
    CONSTRAINT chk_reservations_fulfilled
        CHECK (
            fulfilled_at IS NULL
            OR fulfilled_at >= reservation_date
        ),
    CONSTRAINT fk_reservations_book
        FOREIGN KEY (book_id)
        REFERENCES books (book_id),
    CONSTRAINT fk_reservations_member
        FOREIGN KEY (member_id)
        REFERENCES members (member_id)
);

CREATE TABLE fines (
    fine_id INTEGER PRIMARY KEY,
    loan_id INTEGER NOT NULL UNIQUE,
    amount DECIMAL(10, 2) NOT NULL,
    assessed_on DATE NOT NULL,
    paid_on DATE,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT chk_fines_amount
        CHECK (amount > 0),
    CONSTRAINT chk_fines_status
        CHECK (status IN ('unpaid', 'paid', 'waived')),
    CONSTRAINT chk_fines_paid_date
        CHECK (paid_on IS NULL OR paid_on >= assessed_on),
    CONSTRAINT chk_fines_paid_state
        CHECK (status <> 'paid' OR paid_on IS NOT NULL),
    CONSTRAINT fk_fines_loan
        FOREIGN KEY (loan_id)
        REFERENCES loans (loan_id)
);

INSERT INTO authors (
    author_id, full_name, birth_date, country
) VALUES
    (1, 'George Orwell', DATE '1903-06-25', 'United Kingdom'),
    (2, 'Jane Austen', DATE '1775-12-16', 'United Kingdom'),
    (3, 'Neil Gaiman', DATE '1960-11-10', 'United Kingdom'),
    (4, 'Terry Pratchett', DATE '1948-04-28', 'United Kingdom');

INSERT INTO publishers (
    publisher_id, name, city, country
) VALUES
    (1, 'Secker & Warburg', 'London', 'United Kingdom'),
    (2, 'T. Egerton', 'London', 'United Kingdom'),
    (3, 'HarperCollins', 'New York', 'United States');

INSERT INTO categories (
    category_id, name, description
) VALUES
    (
        1,
        'Dystopian Fiction',
        'Fiction about oppressive societies and restricted freedom.'
    ),
    (
        2,
        'Classic Romance',
        'Influential romantic fiction with lasting literary value.'
    ),
    (
        3,
        'Fantasy',
        'Fiction featuring supernatural or mythological elements.'
    );

INSERT INTO books (
    book_id, isbn, title, publication_year, language_code,
    page_count, publisher_id, category_id
) VALUES
    (1, '9780451524935', '1984', 1949, 'en', 328, 1, 1),
    (
        2,
        '9780141439518',
        'Pride and Prejudice',
        1813,
        'en',
        432,
        2,
        2
    ),
    (3, '9780060853983', 'Good Omens', 1990, 'en', 432, 3, 3);

INSERT INTO book_authors (
    book_id, author_id, author_order
) VALUES
    (1, 1, 1),
    (2, 2, 1),
    (3, 3, 1),
    (3, 4, 2);

INSERT INTO members (
    member_id, full_name, email, phone, join_date, membership_status
) VALUES
    (
        1,
        'Aigerim Sadykova',
        'aigerim.sadykova@example.com',
        '+7-701-111-2233',
        DATE '2025-09-01',
        'active'
    ),
    (
        2,
        'Dias Tulegenov',
        'dias.tulegenov@example.com',
        '+7-702-222-3344',
        DATE '2025-10-15',
        'suspended'
    ),
    (
        3,
        'Madina Kassenova',
        'madina.kassenova@example.com',
        '+7-705-333-4455',
        DATE '2026-01-20',
        'active'
    );

INSERT INTO staff (
    staff_id, full_name, email, job_title, hire_date
) VALUES
    (
        1,
        'Aida Nurpeisova',
        'aida.nurpeisova@library.example',
        'Librarian',
        DATE '2021-02-15'
    ),
    (
        2,
        'Timur Akhmetov',
        'timur.akhmetov@library.example',
        'Senior Librarian',
        DATE '2019-08-01'
    ),
    (
        3,
        'Dana Serikova',
        'dana.serikova@library.example',
        'Archivist',
        DATE '2022-11-10'
    );

INSERT INTO book_copies (
    copy_id, book_id, inventory_code, acquired_on,
    condition_status, availability_status
) VALUES
    (1, 1, 'LIB-1984-001', DATE '2024-01-10', 'good', 'loaned'),
    (2, 2, 'LIB-PP-001', DATE '2024-02-12', 'worn', 'available'),
    (3, 3, 'LIB-GO-001', DATE '2024-03-05', 'good', 'reserved'),
    (4, 1, 'LIB-1984-002', DATE '2024-04-15', 'good', 'available');

INSERT INTO loans (
    loan_id, copy_id, member_id, processed_by_staff_id,
    loan_date, due_date, returned_date, status
) VALUES
    (
        1, 1, 1, 1,
        DATE '2026-08-01', DATE '2026-08-15', NULL, 'overdue'
    ),
    (
        2, 2, 2, 2,
        DATE '2026-07-01', DATE '2026-07-15',
        DATE '2026-07-18', 'returned'
    ),
    (
        3, 4, 3, 1,
        DATE '2026-08-10', DATE '2026-08-25',
        DATE '2026-08-28', 'returned'
    );

INSERT INTO reservations (
    reservation_id, book_id, member_id,
    reservation_date, status, fulfilled_at
) VALUES
    (
        1, 3, 1,
        TIMESTAMP '2026-08-20 10:00:00', 'queued', NULL
    ),
    (
        2, 2, 3,
        TIMESTAMP '2026-08-01 12:00:00', 'fulfilled',
        TIMESTAMP '2026-08-02 09:30:00'
    ),
    (
        3, 1, 2,
        TIMESTAMP '2026-08-25 14:00:00', 'cancelled', NULL
    );

INSERT INTO fines (
    fine_id, loan_id, amount, assessed_on, paid_on, status
) VALUES
    (1, 1, 12.50, DATE '2026-08-16', NULL, 'unpaid'),
    (
        2, 2, 5.00,
        DATE '2026-07-16', DATE '2026-07-20', 'paid'
    ),
    (3, 3, 3.00, DATE '2026-08-26', NULL, 'waived');

COMMIT;
