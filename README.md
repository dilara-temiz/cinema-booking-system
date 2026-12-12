# Cinema Ticket Booking System

## Project Overview

A relational database project developed as part of the Database course.

The system manages customers, movies, cinema halls, screenings, seats, bookings, and payment records.

The original project was developed using Microsoft SQL Server and later adapted to MySQL.

## Technologies Used

- MySQL
- MySQL Workbench
- SQL
- Relational Database Design

## Database Structure

The database consists of seven tables:

- Customer
- Movie
- CinemaHall
- Screening
- Seat
- Booking
- Payment

## Features

- Primary and foreign key relationships
- Database normalization (1NF, 2NF, 3NF)
- NOT NULL, UNIQUE, CHECK and DEFAULT constraints
- Prevention of duplicate seat bookings for the same screening
- INSERT, UPDATE and DELETE operations
- WHERE and ORDER BY queries
- JOIN and GROUP BY queries
- Aggregate functions
- Database view for booking details
- Index for movie titles

## Project Files

- `cinema_booking_db.sql`: Database structure and sample data.
- `queries.sql`: Example SQL queries and operations.

## Installation and Setup

1. Install MySQL 8.0 or later and MySQL Workbench.
2. Open `cinema_booking_db.sql` in MySQL Workbench.
3. Execute the SQL script to create the database. Use a fresh database environment to avoid overwriting existing tables.
4. Open `queries.sql` to test the SQL operations.

## Notes

This is an educational database project.

All customer records contain fictional sample data.

UPDATE and DELETE examples use transactions and ROLLBACK to preserve the original sample data.

Seat and screening hall consistency is not automatically enforced by the current schema.

## Development

This project was originally developed as a group project.

MySQL adaptation: Dilara Temiz