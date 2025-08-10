SELECT b.title , m.name, l.loan_date
 FROM loan l
 JOIN books b ON l.books_id = b.books_id
 JOIN members m ON l.members_id = m.members_id
 WHERE l.return_date IS NULL;
 
 SELECT DISTINCT m.name 
 FROM members m 
 JOIN loan l ON m.members_id = l.member_id;
 
 SELECT m.name , COUNT(*) AS total_loans 
 FROM members m
 JOIN loan l ON m.members_id = l.member_id
 GROUP BY m.name ;
 
 SELECT *
 FROM  books
 WHERE books_id NOT IN  (
 SELECT books_id
	FROM loan 
    WHERE return_date IS NULL AND books_id IS NOT NULL
 );