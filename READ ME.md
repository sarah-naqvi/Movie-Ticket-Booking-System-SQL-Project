Movie Ticket Booking System – SQL Project

📌 Project Overview

The Movie Ticket Booking System is a database project built using MySQL to simulate a real-world ticket booking platform for movies.
It covers:

Managing customer details

Tracking theaters and locations

Storing movie details, show timings, and durations

Booking tickets for customers


This project demonstrates SQL table creation, constraints, data insertion, updates, and queries.


---

🗂 Database Design

1. customers Table

Stores customer information.

Column Name	Data Type	Constraints	Description

customer_id	INT	PRIMARY KEY, AUTO_INCREMENT	Unique ID for each customer
customer_name	VARCHAR(100)	NOT NULL	Customer’s full name
customer_email	VARCHAR(100)	NOT NULL, UNIQUE	Email ID of the customer
customer_phone	VARCHAR(15)	NOT NULL	Customer’s phone number



---

2. theaters Table

Stores theater details and locations.

Column Name	Data Type	Constraints	Description

theater_id	INT	PRIMARY KEY, AUTO_INCREMENT	Unique ID for each theater
name	VARCHAR(100)	NOT NULL	Theater name
location	VARCHAR(100)	NOT NULL	City or area of the theater



---

3. movies Table

Stores movie details.

Column Name	Data Type	Constraints	Description

movie_id	INT	PRIMARY KEY, AUTO_INCREMENT	Unique ID for each movie
title	VARCHAR(100)	NOT NULL	Movie title
genre	VARCHAR(50)	NOT NULL	Genre of the movie (Action, Drama, etc.)
duration	INT	NOT NULL	Duration in minutes



---

4. shows Table

Stores show details for each movie in a theater.

Column Name	Data Type	Constraints	Description

show_id	INT	PRIMARY KEY, AUTO_INCREMENT	Unique ID for each show
movie_id	INT	FOREIGN KEY (movies.movie_id)	Movie being shown
theater_id	INT	FOREIGN KEY (theaters.theater_id)	Theater where it’s shown
show_time	DATETIME	NOT NULL	Date and time of the show



---

5. bookings Table

Stores ticket booking details.

Column Name	Data Type	Constraints	Description

booking_id	INT	PRIMARY KEY, AUTO_INCREMENT	Unique ID for each booking
customer_id	INT	FOREIGN KEY (customers.customer_id)	Customer who booked
show_id	INT	FOREIGN KEY (shows.show_id)	Show booked
seats_booked	INT	NOT NULL	Number of seats booked
booking_date	DATETIME	NOT NULL	Date and time of booking


--SQL Functionalities Demonstrated

CREATE TABLE with constraints (PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE, AUTO_INCREMENT)

INSERT INTO for adding data

UPDATE to modify existing records

SELECT queries for fetching data

FOREIGN KEY relationships between tables

DATETIME usage for show timings and booking dates