
CREATE DATABASE travel_planner_db;
USE travel_planner_db;


CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    password VARCHAR(50)
);


CREATE TABLE trips (
    trip_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    destination VARCHAR(100),
    start_date DATE,
    end_date DATE,
    budget INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


CREATE TABLE expenses (
    expense_id INT AUTO_INCREMENT PRIMARY KEY,
    trip_id INT,
    expense_name VARCHAR(100),
    amount INT,
    FOREIGN KEY (trip_id) REFERENCES trips(trip_id)
);

CREATE TABLE notes (
    note_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    note TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


INSERT INTO users (name, email, password)
VALUES ('Akshath', 'akshath@gmail.com', '12345');

INSERT INTO trips (user_id, destination, start_date, end_date, budget)
VALUES (1, 'Goa', '2026-01-12', '2026-01-16', 18000);

INSERT INTO expenses (trip_id, expense_name, amount)
VALUES (1, 'Hotel', 8000),
       (1, 'Travel', 5000);

INSERT INTO notes (user_id, note)
VALUES (1, 'Book hotel and renew ID proof');

