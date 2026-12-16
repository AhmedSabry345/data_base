CREATE OR REPLACE PROCEDURE public.return_book(p_borrowing_id integer)
LANGUAGE plpgsql
AS $$
DECLARE
    v_copy_id integer;
    v_book_id integer;
    v_status  varchar;
    v_fine    numeric(10,2);
BEGIN
    SELECT copy_id, status INTO v_copy_id, v_status
      FROM public.borrowing
     WHERE borrowing_id = p_borrowing_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Borrowing % does not exist', p_borrowing_id;
    END IF;

    IF v_status = 'Returned' THEN
        RAISE EXCEPTION 'Borrowing % is already returned', p_borrowing_id;
    END IF;

    UPDATE public.borrowing
       SET return_date = CURRENT_DATE, status = 'Returned'
     WHERE borrowing_id = p_borrowing_id;

    UPDATE public.book_copy SET status = 'Available'
     WHERE copy_id = v_copy_id
    RETURNING book_id INTO v_book_id;

    UPDATE public.book
       SET borrowed_copies = GREATEST(borrowed_copies - 1, 0)
     WHERE book_id = v_book_id;

    v_fine := public.calculate_fine(p_borrowing_id);

    IF sign(v_fine) = 1
       AND NOT EXISTS (SELECT 1 FROM public.fine WHERE borrowing_id = p_borrowing_id) THEN
        INSERT INTO public.fine (issue_date, reason, amount, payment_status, borrowing_id)
        VALUES (CURRENT_DATE, 'Late return', v_fine, 'Unpaid', p_borrowing_id);
    END IF;
END;
$$;
