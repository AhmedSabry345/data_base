-- Library Management System
-- Phase 2: Materialized_Views.sql
-- Run AFTER Hibernate has created the tables and the data seeding has run.
-- Materialized views store their results, so REFRESH whenever data changes.

DROP MATERIALIZED VIEW IF EXISTS public.book_popularity;
DROP MATERIALIZED VIEW IF EXISTS public.member_activity_summary;


-- 1) book_popularity: how many times each book was borrowed, ranked most -> least
CREATE MATERIALIZED VIEW public.book_popularity AS
SELECT
    b.book_id,
    b.title,
    COUNT(br.borrowing_id) AS total_borrowings,
    COUNT(br.borrowing_id) FILTER (
        WHERE br.return_date IS NULL
    ) AS current_borrowings,
    COUNT(br.borrowing_id) FILTER (
        WHERE br.return_date IS NOT NULL
    ) AS completed_borrowings,
    RANK() OVER (ORDER BY COUNT(br.borrowing_id) DESC) AS popularity_rank
FROM public.book AS b
LEFT JOIN public.book_copy AS bc
    ON bc.book_id = b.book_id
LEFT JOIN public.borrowing AS br
    ON br.copy_id = bc.copy_id
GROUP BY b.book_id, b.title
ORDER BY popularity_rank, b.title;


-- 2) member_activity_summary: one row per member
--    (total borrowings, overdue count, total fines, unpaid fines)
CREATE MATERIALIZED VIEW public.member_activity_summary AS
WITH borrowing_totals AS (
    SELECT
        member_id,
        COUNT(*) AS total_borrowings,
        COUNT(*) FILTER (WHERE return_date IS NULL) AS current_borrowings,
        COUNT(*) FILTER (
            WHERE return_date IS NULL AND due_date < CURRENT_DATE
        ) AS overdue_borrowings
    FROM public.borrowing
    GROUP BY member_id
),
reservation_totals AS (
    SELECT
        member_id,
        COUNT(*) AS total_reservations
    FROM public.reservation
    GROUP BY member_id
),
fine_totals AS (
    SELECT
        br.member_id,
        COUNT(f.fine_id) AS total_fines,
        COALESCE(SUM(f.amount), 0) AS total_fine_amount,
        COALESCE(SUM(f.amount) FILTER (
            WHERE f.payment_status = 'Unpaid'
        ), 0) AS unpaid_fine_amount
    FROM public.borrowing AS br
    JOIN public.fine AS f
        ON f.borrowing_id = br.borrowing_id
    GROUP BY br.member_id
)
SELECT
    m.member_id,
    m.name AS member_name,
    m.membership_status,
    COALESCE(bt.total_borrowings, 0) AS total_borrowings,
    COALESCE(bt.current_borrowings, 0) AS current_borrowings,
    COALESCE(bt.overdue_borrowings, 0) AS overdue_borrowings,
    COALESCE(rt.total_reservations, 0) AS total_reservations,
    COALESCE(ft.total_fines, 0) AS total_fines,
    COALESCE(ft.total_fine_amount, 0) AS total_fine_amount,
    COALESCE(ft.unpaid_fine_amount, 0) AS unpaid_fine_amount
FROM public.member AS m
LEFT JOIN borrowing_totals AS bt
    ON bt.member_id = m.member_id
LEFT JOIN reservation_totals AS rt
    ON rt.member_id = m.member_id
LEFT JOIN fine_totals AS ft
    ON ft.member_id = m.member_id;


-- Unique indexes (allow REFRESH MATERIALIZED VIEW CONCURRENTLY and speed up lookups)
CREATE UNIQUE INDEX idx_book_popularity_book_id
    ON public.book_popularity (book_id);
CREATE UNIQUE INDEX idx_member_activity_member_id
    ON public.member_activity_summary (member_id);


-- Refresh after inserting/updating/deleting data:
REFRESH MATERIALIZED VIEW public.book_popularity;
REFRESH MATERIALIZED VIEW public.member_activity_summary;


-- Optional checks (take screenshots of these in pgAdmin):
-- SELECT * FROM public.book_popularity ORDER BY popularity_rank;
-- SELECT * FROM public.member_activity_summary ORDER BY total_borrowings DESC;
