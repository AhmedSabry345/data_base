
-- borowing indexes

-- id index
CREATE INDEX idx_borrowing_member
ON borrowing(member_id);

-- due date index
CREATE INDEX idx_borrowing_due_date
ON borrowing(due_date);

-- borrowed copy index
CREATE INDEX idx_borrowing_copy
ON borrowing(copy_id);


--BookCopy indexes

--id index
CREATE INDEX idx_book_copy_book
ON book_copy(book_id);

-- shel id index
CREATE INDEX idx_book_copy_shelf
ON book_copy(shelf_id);


-- Reservation index

-- member id index
CREATE INDEX idx_reservation_member
ON reservation(member_id);


-- book id index
CREATE INDEX idx_reservation_book
ON reservation(book_id);


-- Book indexes

-- category id index
CREATE INDEX idx_book_category
ON book(category_id);
