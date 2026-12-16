-- 1) Independent tables
INSERT INTO category (category_id, category_name) VALUES
  (1, 'Physics'),
  (2, 'Computer Science'),
  (3, 'Literature'),
  (4, 'Mathematics'),
  (5, 'History');

INSERT INTO publisher (publisher_id, name, address, phone) VALUES
  (1, 'Addison-Wesley', 'Boston, USA', '1234567890'),
  (2, 'Penguin Books', 'London, UK', '2025550101'),
  (3, 'Dar El Shorouk', 'Cairo, Egypt', '0227956000'),
  (4, 'MIT Press', 'Cambridge, USA', '6172535255'),
  (5, 'Prentice Hall', 'New Jersey, USA', '2015092000');

INSERT INTO author (author_id, name, birth_date, nationality) VALUES
  (1, 'Richard Feynman', '1918-05-11', 'American'),
  (2, 'Robert C. Martin', '1952-12-05', 'American'),
  (3, 'Naguib Mahfouz', '1911-12-11', 'Egyptian'),
  (4, 'Thomas H. Cormen', '1956-01-01', 'American'),
  (5, 'Robert B. Leighton', '1919-09-10', 'American');

INSERT INTO shelf (shelf_id, floor_number, section, capacity) VALUES
  (1, 4, 'Physics', 20),
  (2, 2, 'Computer Science', 30),
  (3, 1, 'Literature', 25),
  (4, 2, 'Algorithms', 15),
  (5, 3, 'Reference', 10);

INSERT INTO member (member_id, name, email, phone, registration_date, membership_status) VALUES
  (1, 'Hafsa Thabet', 'HafsaThabt@gmail.com', '01196788922', '2026-10-15', 'Active'),
  (2, 'Omar Hassan', 'omar.hassan@mail.com', '01011122233', '2026-09-01', 'Active'),
  (3, 'Sara Ali', 'sara.ali@mail.com', '01233344455', '2026-08-20', 'Suspended'),
  (4, 'Youssef Khaled', 'youssef.k@mail.com', '01055566677', '2026-07-12', 'Active'),
  (5, 'Nour Ibrahim', 'nour.ibrahim@mail.com', '01544433221', '2026-11-02', 'Inactive');

INSERT INTO employee (employee_id, first_name, last_name, hire_date, address, "position", email, phone) VALUES
  (1, 'Aya', 'Elshazly', '2025-05-01', 'Cairo, Egypt', 'Librarian', 'Aya@gmail.com', '01129983221'),
  (2, 'Karim', 'Mostafa', '2024-03-10', 'Giza, Egypt', 'Assistant Librarian', 'karim@library.com', '01099988877'),
  (3, 'Mona', 'Adel', '2023-09-01', 'Alexandria, Egypt', 'Librarian', 'mona@library.com', '01277788899'),
  (4, 'Hassan', 'Samir', '2026-01-15', 'Cairo, Egypt', 'Clerk', 'hassan@library.com', '01088877766');

-- 2) Books
INSERT INTO book (book_id, title, isbn, publication_year, total_copies, borrowed_copies, language, edition, category_id, publisher_id) VALUES
  (1, 'Six Easy Pieces', '6780165024273', 1995, 3, 1, 'English', '1', 1, 1),
  (2, 'Clean Code', '9780132350884', 2008, 2, 1, 'English', '1', 2, 5),
  (3, 'Palace Walk', '9789770933114', 1956, 1, 0, 'Arabic', '2', 3, 3),
  (4, 'Introduction to Algorithms', '9780262046305', 2022, 1, 1, 'English', '4', 2, 4),
  (5, 'The Feynman Lectures on Physics', '9780465023820', 2011, 1, 0, 'English', '1', 1, 1);

-- 3) Relationship table and physical copies
INSERT INTO book_author (book_id, author_id) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 1), (5, 5);

INSERT INTO book_copy (copy_id, acquisition_date, status, book_id, shelf_id) VALUES
  (1, '2026-11-01', 'Available', 1, 1),
  (2, '2026-11-01', 'Borrowed', 1, 1),
  (3, '2026-11-01', 'Available', 1, 1),
  (4, '2026-06-15', 'Borrowed', 2, 2),
  (5, '2026-06-15', 'Available', 2, 2),
  (6, '2026-02-10', 'Available', 3, 3),
  (7, '2026-09-20', 'Borrowed', 4, 4),
  (8, '2026-10-05', 'Available', 5, 5);

-- 4) Borrowings
INSERT INTO borrowing (borrowing_id, borrowing_date, due_date, return_date, status, member_id, copy_id, employee_id) VALUES
  (1, '2026-10-20', '2026-11-03', '2026-11-05', 'Returned', 1, 6, 1),
  (2, '2026-12-05', '2026-12-19', NULL, 'Borrowed', 2, 2, 2),
  (3, '2026-11-06', '2026-11-20', NULL, 'Overdue', 1, 4, 1),
  (4, '2026-11-10', '2026-11-24', NULL, 'Overdue', 4, 7, 3),
  (5, '2026-11-15', '2026-11-29', '2026-12-01', 'Returned', 5, 5, 4);

-- 5) Fines
INSERT INTO fine (fine_id, issue_date, reason, amount, payment_status, payment_date, borrowing_id) VALUES
  (1, '2026-11-05', 'Late return', 20.00, 'Paid', '2026-11-06', 1),
  (2, '2026-11-21', 'Overdue book not returned', 100.00, 'Unpaid', NULL, 3),
  (3, '2026-11-25', 'Overdue book not returned', 50.00, 'Unpaid', NULL, 4),
  (4, '2026-12-01', 'Late return', 20.00, 'Paid', '2026-12-02', 5);

-- 6) Reservations
INSERT INTO reservation (reservation_id, reservation_date, expiry_date, status, book_id, member_id) VALUES
  (1, '2026-12-07', '2026-12-14', 'Pending', 1, 1),
  (2, '2026-12-08', '2026-12-15', 'Active', 2, 2),
  (3, '2026-11-01', '2026-11-08', 'Expired', 3, 3),
  (4, '2026-11-10', '2026-11-17', 'Cancelled', 2, 3),
  (5, '2026-12-08', '2026-12-15', 'Active', 4, 5),
  (6, '2026-12-09', '2026-12-16', 'Pending', 5, 2);

-- 7) Reset sequences
SELECT setval(pg_get_serial_sequence('public.category','category_id'), (SELECT MAX(category_id) FROM category));
SELECT setval(pg_get_serial_sequence('public.publisher','publisher_id'), (SELECT MAX(publisher_id) FROM publisher));
SELECT setval(pg_get_serial_sequence('public.author','author_id'), (SELECT MAX(author_id) FROM author));
SELECT setval(pg_get_serial_sequence('public.shelf','shelf_id'), (SELECT MAX(shelf_id) FROM shelf));
SELECT setval(pg_get_serial_sequence('public.member','member_id'), (SELECT MAX(member_id) FROM member));
SELECT setval(pg_get_serial_sequence('public.employee','employee_id'), (SELECT MAX(employee_id) FROM employee));
SELECT setval(pg_get_serial_sequence('public.book','book_id'), (SELECT MAX(book_id) FROM book));
SELECT setval(pg_get_serial_sequence('public.book_copy','copy_id'), (SELECT MAX(copy_id) FROM book_copy));
SELECT setval(pg_get_serial_sequence('public.borrowing','borrowing_id'), (SELECT MAX(borrowing_id) FROM borrowing));
SELECT setval(pg_get_serial_sequence('public.fine','fine_id'), (SELECT MAX(fine_id) FROM fine));
SELECT setval(pg_get_serial_sequence('public.reservation','reservation_id'), (SELECT MAX(reservation_id) FROM reservation));
