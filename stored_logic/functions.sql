
CREATE OR REPLACE FUNCTION calculate_fine(
    p_borrowing_id INTEGER,
    p_daily_rate NUMERIC DEFAULT 5
)
RETURNS NUMERIC(10,2)
LANGUAGE plpgsql
AS $$
DECLARE
    v_due_date DATE;
    v_return_date DATE;
    v_late_days INTEGER;
    v_amount NUMERIC(10,2);
BEGIN

    SELECT due_date, return_date
    INTO v_due_date, v_return_date
    FROM borrowing
    WHERE borrowing_id = p_borrowing_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Borrowing ID % does not exist',
        p_borrowing_id;
    END IF;

    IF v_return_date IS NULL THEN
        RAISE EXCEPTION 'The book has not been returned yet';
    END IF;

    v_late_days := GREATEST(v_return_date - v_due_date, 0);

    v_amount := v_late_days * p_daily_rate;

    RETURN v_amount;

END;
$$;
