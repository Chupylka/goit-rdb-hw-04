SELECT *
FROM books b
INNER JOIN borrowed_books bb ON b.book_id = bb.book_id;