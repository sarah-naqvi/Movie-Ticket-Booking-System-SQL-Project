INSERT INTO movies (movie_id, title, genre, duration)
VALUES
(101, 'Buddy Comedy', 'Comedy', 110),
(123, 'Inception', 'Sci-Fi', 140),
(98, 'The Lion King', 'Animation', 88),
(12, 'The Jungle Book', 'Animation', 120);

INSERT INTO theaters (theater_id, name, location)
VALUES
(2, 'PVR Cinemas', 'Cannaught Place, Delhi'),
(10, 'INOX', 'Phoenix Palassio, Lucknow'),
(1, 'Carnival Cinemas', 'MG Road, Banguluru'),
(9, 'Cinepolis', 'Alpha One Mall, Ahmedabad');

INSERT INTO shows(show_id, movie_id,theater_id, show_date, show_time, available_seats, total_seats)
VALUES
(24, 101, 2, '2025-02-23', '14:30:00', 19, 50),
(60, 123, 10,'2025-04-04', '12:23:23',50, 50),
(02, 98, 1, '2025-04-05', '16:00:00', 21, 50),
(13, 12, 9, '2025-05-25', '15:30:30', 02, 50);

INSERT INTO bookings (booking_id, show_id, customer_name, customer_phone, tickets_booked, booking_date)
VALUES
(12, 24,'HARRY POTTER', '+91 2497349530', 02, '2025-02-23 14:30:00'),
(80, 60, 'RANI LAXMIBAI', '+91 9839792802', 01, '2025-04-04 12:23:23'),
(55, 02, 'WONDER WOMAN', '+91 7562038811', 01, '2025-04-04 16:00:00'),
(11, 13, 'MAHATMA GANDHI', '+91 1234567890',01, '2025-05-25 15:30:30');