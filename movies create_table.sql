CREATE DATABASE moviesss;
use moviesss;

CREATE TABLE  movies(
movie_id INT NOT NULL auto_increment Primary KEY,
title VARCHAR(100),
genre VARCHAR(100),
duration INT NOT NULL 
);

CREATE TABLE theaters(
theater_id INT NOT NULL auto_increment PRIMARY KEY ,
name VARCHAR(100),
location VARCHAR(100)
);

CREATE TABLE shows(
show_id INT NOT NULL auto_increment PRIMARY KEY,
movie_id INT NOT NULL,
FOREIGN KEY(movie_id) references movies(movie_id),
theater_id INT NOT NULL,
FOREIGN KEY(theater_id) references theaters(theater_id),
show_date DATE ,
show_time TIME ,
available_seats INT ,
total_seats INT
);

CREATE TABLE bookings (
booking_id INT NOT NULL auto_increment PRIMARY KEY,
show_id INT,
FOREIGN KEY(show_id) references shows(show_id),
customer_name VARCHAR(100),
customer_phone VARCHAR(15),
tickets_booked INT NOT NULL ,
booking_date DATETIME NOT NULL
);