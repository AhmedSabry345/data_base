-- Library Management System
-- Phase 2: Views.sql
-- Run AFTER Hibernate has created the tables (and ideally after data seeding).
-- Table/column names must match the documentation (snake_case), so every entity
-- needs @Table(name = "...") and @Column(name = "...").

DROP VIEW IF EXISTS public.book_details;
DROP VIEW IF EXISTS public.active_borrowings;
DROP VIEW IF EXISTS public.overdue_borrowings;


-- 1) book_details: each book with category, authors and publishers in one row
CREATE VIEW public.book_details AS
SELECT
    b.book_id,
    b.title,
    b.isbn,
    b.edition,
    b.publication_year,
    b.language,
    b.total_copies,
    b.borrowed_copies,
    c.category_name,
    COALESCE(a.authors, 'No author recorded') AS authors,
    COALESCE(p.publishers, 'No publisher recorded') AS publishers
FROM public.book AS b
JOIN public.category AS c
    ON c.category_id = b.category_id
LEFT JOIN (
    SELECT
        ba.book_id,
        STRING_AGG(DISTINCT au.name, ', ' ORDER BY au.name) AS authors
    FROM public.book_author AS ba
    JOIN public.author AS au
        ON au.author_id = ba.author_id
    GROUP BY ba.book_id
) AS a
    ON a.book_id = b.book_id
LEFT JOIN (
    SELECT
        bp.book_id,
        STRING_AGG(DISTINCT pu.name, ', ' ORDER BY pu.name) AS publishers
    FROM public.book_publisher AS bp
    JOIN public.publisher AS pu
        ON pu.publisher_id = bp.publisher_id
    GROUP BY bp.book_id
) AS p
    ON p.book_id = b.book_id;


-- 2) active_borrowings: every borrowing not yet returned
--    (status can be 'Borrowed' or 'Overdue' while return_date is NULL)
CREATE VIEW public.active_borrowings AS
SELECT
    br.borrowing_id,
    br.borrowing_date,
    br.due_date,
    br.status,
    m.member_id,
    m.name AS member_name,
    bc.copy_id,
    b.book_id,
    b.title AS book_title,
    e.employee_id,
    e.name AS employee_name
FROM public.borrowing AS br
JOIN public.member AS m
    ON m.member_id = br.member_id
JOIN public.book_copy AS bc
    ON bc.copy_id = br.copy_id
JOIN public.book AS b
    ON b.book_id = bc.book_id
JOIN public.employee AS e
    ON e.employee_id = br.employee_id
WHERE br.return_date IS NULL
  AND br.status IN ('Borrowed', 'Overdue');


-- 3) overdue_borrowings: past due date and not returned, with member contact + days late
CREATE VIEW public.overdue_borrowings AS
SELECT
    br.borrowing_id,
    br.borrowing_date,
    br.due_date,
    CURRENT_DATE - br.due_date AS days_overdue,
    br.status,
    m.member_id,
    m.name AS member_name,
    m.phone AS member_phone,
    m.email AS member_email,
    bc.copy_id,
    b.book_id,
    b.title AS book_title
FROM public.borrowing AS br
JOIN public.member AS m
    ON m.member_id = br.member_id
JOIN public.book_copy AS bc
    ON bc.copy_id = br.copy_id
JOIN public.book AS b
    ON b.book_id = bc.book_id
WHERE br.return_date IS NULL
  AND br.due_date < CURRENT_DATE;


-- Optional checks (take screenshots of these in pgAdmin):
-- SELECT * FROM public.book_details;
-- SELECT * FROM public.active_borrowings;
-- SELECT * FROM public.overdue_borrowings ORDER BY days_overdue DESC;
