CREATE DATABASE IF NOT EXISTS mma_gym;
USE mma_gym;

-- Members Table
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT,
    full_name VARCHAR(255),
    password VARCHAR(255),
    health_status VARCHAR(255),
    membership_type VARCHAR(255),
    
    PRIMARY KEY (member_id)
);

-- Trainers Table
CREATE TABLE Trainers (
    trainer_id INT AUTO_INCREMENT,
    trainer_name VARCHAR(255),
    specialty VARCHAR(255),
    
    PRIMARY KEY (trainer_id)
);

-- Schedules Table 
CREATE TABLE Schedules (
    schedule_id INT AUTO_INCREMENT,
    trainer_id INT,
    member_id INT,
    class_type VARCHAR(255),
    time_slot VARCHAR(255),
    room VARCHAR(255),
    
    PRIMARY KEY (schedule_id),
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- Payments Table
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT,
    member_id INT,
    amount DECIMAL(10,2),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    PRIMARY KEY (payment_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- Enrollments Table
CREATE TABLE class_enrollments (
    member_id INT,
    schedule_id INT,
    PRIMARY KEY (member_id, schedule_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (schedule_id) REFERENCES schedules(schedule_id)
);






