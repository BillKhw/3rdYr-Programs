CREATE TABLE movie_theater.customers (
	customer_id int,
    customer_name varchar(255),
    PRIMARY KEY (customer_id)
);

CREATE TABLE movie_theater.movies (
	movie_id int,
    movie_name varchar(255),
    PRIMARY KEY (movie_id)
);

CREATE TABLE movie_theater.rooms (
	room_id int,
    room_number varchar(255),
    PRIMARY KEY (room_id)
);

CREATE TABLE movie_theater.timeSlotsAndRoom (
	time_slot_id int,
    time_slot varchar(255),
    room_id int,
    movie_id int,
    
    PRIMARY KEY (time_slot_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

CREATE TABLE movie_theater.movieTickets (
	movie_id int,
    customer_id int,
    time_slot_id int,
    
    PRIMARY KEY (movie_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (time_slot_id) REFERENCES timeSlotsAndRoom(time_slot_id)
);

-- Inserting Data

INSERT INTO movie_theater.customers
VALUES (1, 'Max Daniels');

INSERT INTO movie_theater.customers
VALUES (4, 'Meghan Ivan');

INSERT INTO movie_theater.customers
VALUES (8, 'Stephan Lot');

INSERT INTO movie_theater.movies
VALUES (5, 'Cars');

INSERT INTO movie_theater.movies
VALUES (7, 'Baby Driver');

INSERT INTO movie_theater.movies
VALUES (10, 'Fist Fight');

INSERT INTO movie_theater.rooms
VALUES (2, '2A');

INSERT INTO movie_theater.rooms
VALUES (4, '4A');

INSERT INTO movie_theater.rooms
VALUES (7, '3B');

INSERT INTO movie_theater.timeSlotsAndRoom
VALUES (3, '1PM - 3PM', 4, 7);

INSERT INTO movie_theater.timeSlotsAndRoom
VALUES (5, '3PM - 5PM', 2, 7);

INSERT INTO movie_theater.timeSlotsAndRoom
VALUES (7, '2PM - 4PM', 7, 10);

INSERT INTO movie_theater.movieTickets
VALUES (1, 8, 3);

INSERT INTO movie_theater.movieTickets
VALUES (2, 4, 7);

INSERT INTO movie_theater.movieTickets
VALUES (3, 8, 5);

-- Selecting all time slots where the movie_id is 7

SELECT movie_id 
FROM movie_theater.movies
WHERE movie_id = 7;

-- Updating the record where room_id is 4, changing the room_number to 1C

UPDATE movie_theater.rooms
SET room_id = 4
WHERE room_id = '1C';

-- Deleting data from movie tickets where customer_id is 8

DELETE FROM movie_theater.movie_tickets
WHERE customer_id = 8;

-- Dropping the movie tickets table from this DB

DROP TABLE movie_theater.movie_tickets;

-- AND

SELECT *
FROM movie_theater.timeSlotsAndRoom
WHERE room_id = 2 AND movide_id = 7;

-- OR

SELECT *
FROM movie_theater.movies
WHERE movie_name = 'Cars' OR 'Fist Fight';

-- NOT

SELECT *
FROM movie_theater.movieTickets
WHERE NOT customer_id = 8;

-- BETWEEN

SELECT *
FROM movie_theater.customers
WHERE customer_id BETWEEN 2 AND 12;

-- COUNT

SELECT Count(*)
FROM movie_theater.movieTickets
WHERE customer_id = 8;

-- GROUP BY (movie tickets purchase by eachcustomer customer id focus)

SELECT Count(*), customer_id
FROM movie_theater.movieTickets
GROUP BY customer_id;

-- ORDER BY -retrieves a table containing all customers from the "customers" table in descending ORDER BY customer id.

SELECT * 
FROM movie_theater.customers
ORDER BY customer_id DESC;

-- INNER JOIN

SELECT movieTickets.movie_ticket_id, customers.customer_name, timeSlotsAndRoom.time_slot
FROM movie_theater.movieTickets
INNER JOIN movie_theater.customers
ON movieTickets.movie_ticket_id = customers.customer_name
INNER JOIN movie_theater.timeSlotsAndRoom
ON movieTickets.time_slot_id = movie_theater.timeSlotsAndRoom;




