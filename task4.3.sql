SELECT *
FROM books b
LEFT JOIN borrowed_books bb ON b.book_id = bb.book_id;