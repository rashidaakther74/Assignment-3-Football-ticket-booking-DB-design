
-- SYSTEM: Football Ticket Booking System Database Setup 



-- DROP TABLES IF THEY ALREADY EXIST TO PREVENT CONFLICTS
drop table if exists Users;
drop table if exists Matches;
drop table if exists Bookings;

create database football_ticket_booking;

-- 1. CREATE "USERS" TABLE
create table Users (
  user_id serial primary key,
  full_name varchar(40) not null,
  email varchar(20) unique not null,
  role varchar(20) not null check(role in('Ticket Manager', 'Football Fan')),
  phone_number varchar(20)
);

-- 2. CREATE "MATCHES" TABLE
create table Matches (
    match_id serial primary key,
    fixture varchar(100) not null,
    tournament_category varchar(50) not null,
    base_ticket_price decimal(10,2) not null check (base_ticket_price > 0),
    match_status varchar(20) not null check (
    match_status in ('Available', 'Selling Fast', 'Sold Out','Postponed'))
);
  
-- 3. CREATE "BOOKINGS" TABLE
create table Bookings (
    booking_id serial primary key,
    user_id int references users(user_id) not null,
    match_id int references matches(match_id) not null,
    seat_number varchar(10),
    payment_status varchar(20) check (
    payment_status in ('Confirmed', 'Pending', 'Cancelled', 'Refunded')),
    total_cost decimal(10,2) not null CHECK (total_cost > 0)
);


-- 01. ===============================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO "USERS"
-- ===================================================

INSERT INTO users (user_id, full_name, email, role, phone_number)
VALUES
(1, 'Tanvir Rahman', 'tanvir@mail.com', 'Football Fan', '+8801912345678'),
(2, 'Tanbir Ahmed', 'tanbir2@mail.com', 'Football Fan', '+8801812345679'),
(3, 'Sajjad Karim', 'sajjad@mail.com', 'Ticket Manager', '+8801712345680'),
(4, 'Jannat Sultana', 'jannat@mail.com', 'Football Fan', '+8801612345681'),
(5, 'Rakib Hasan', 'rakib@mail.com', 'Football Fan', '+8801512345682'),
(6, 'Nusrat Jahan', 'nusrat@mail.com', 'Football Fan', '+8801312345683'),
(7, 'Mehedi Hossain', 'mehedi@mail.com', 'Football Fan', '+8801412345684'),
(8, 'Farhan Ahmed', 'farhan@mail.com', 'Football Fan', '+8801712345685'),
(9, 'Rifat Islam', 'rifat@mail.com', 'Football Fan', '+8801812345686'),
(10, 'Mim Akter', 'mim@mail.com', 'Football Fan', '+8801912345687'),
(11, 'Arif Uddin', 'arif@mail.com', 'Ticket Manager', '+8801612345688'),
(12, 'Sabbir Kabir', 'sabbir@mail.com', 'Football Fan', '+8801512345689'),
(13, 'Priya Yasmin', 'priya@mail.com', 'Football Fan', '+8801312345690'),
(14, 'Ayaan Chowdhury', 'ayaan@mail.com', 'Football Fan', '+8801412345691'),
(15, 'Lina Noor', 'lina@mail.com', 'Football Fan', '+8801712345692'),
(16, 'Mark Taylor', 'mark@mail.com', 'Football Fan', '+8801812345693'),
(17, 'Sophia Lee', 'sophia@mail.com', 'Football Fan', '+8801912345694'),
(18, 'Daniel Martinez', 'daniel@mail.com', 'Football Fan', '+8801612345695'),
(19, 'Emma Brown', 'emma@mail.com', 'Football Fan', '+8801512345696'),
(20, 'John Haque', 'john@mail.com', 'Ticket Manager', '+8801312345697'),
(21, 'Rafiq Haque', 'rafiq@mail.com', 'Football Fan', '+8801712345698');
-- 02. ==================================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO "MATCHES"

INSERT INTO Matches (match_id, fixture, tournament_category, base_ticket_price, match_status)
VALUES
(101, 'Real Madrid vs Bayern Munich', 'Champions League', 160.00, 'Available'),
(102, 'Manchester City vs Arsenal', 'Premier League', 125.00, 'Selling Fast'),
(103, 'PSG vs Inter Milan', 'Champions League', 145.00, 'Available'),
(104, 'AC Milan vs Juventus', 'Serie A', 95.00, 'Sold Out'),
(105, 'Roma vs Napoli', 'Serie A', 85.00, 'Available'),
(106, 'Chelsea vs Tottenham', 'Premier League', 115.00, 'Available'),
(107, 'Barcelona vs Borussia Dortmund', 'Champions League', 150.00, 'Available'),
(108, 'Atletico Madrid vs Sevilla', 'La Liga', 120.00, 'Selling Fast'),
(109, 'Inter Milan vs Lazio', 'Serie A', 100.00, 'Available'),
(110, 'Liverpool vs PSG', 'Champions League', 165.00, 'Sold Out');

-- 03. =================================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO "BOOKINGS"
-- =====================================================

INSERT INTO Bookings (booking_id, user_id, match_id, seat_number, payment_status, total_cost)
VALUES
(501, 1, 101, 'A-05', 'Confirmed', 115.00),
(502, 1, 102, 'B-11', 'Pending', 105.00),
(503, 2, 103, 'C-07', 'Confirmed', 98.00),
(504, 2, 104, 'D-14', 'Refunded', 88.00),
(505, 3, 105, 'E-09', 'Pending', 85.00),
(506, 4, 106, 'F-03', 'Confirmed', 95.00),
(507, 5, 107, 'G-16', NULL, 100.00),
(508, 6, 108, 'H-22', 'Pending', 92.00),
(509, 7, 109, 'I-08', 'Confirmed', 87.00),
(510, 8, 110, 'J-12', 'Cancelled', 145.00),
(511, 9, 101, 'K-04', NULL, 115.00),
(512, 10, 102, 'L-19', 'Confirmed', 105.00),
(513, 11, 103, 'M-06', 'Pending', 98.00),
(514, 12, 104, 'N-10', 'Refunded', 88.00),
(515, 13, 105, 'O-15', 'Confirmed', 85.00);


-- =================
-- SQL Queries
-- =================

-- Query 1: Retrieve all upcoming football matches belonging to the
-- 'Champions League' where the match status is 'Available'.

select match_id, fixture, round(base_ticket_price) as base_ticket_price from matches
where tournament_category = 'Champions League';

  
-- Query 2: Search for all users whose full names start with 'Tanvir'
-- or contain the phrase 'Haque' (case-insensitive).

select user_id, full_name, email from users
where full_name like 'Tanvir%' or full_name like '%Haque%';

  
-- Query 3: Retrieve all booking records where the payment status is missing (NULL),
--replacing the empty result with 'Action Required'.

select booking_id, user_id, match_id, coalesce(payment_status,'Action Required')
as systematic_status
from bookings
where payment_status is Null ;

  
-- Query 4: Retrieve match booking details along with the User's
-- full name and the scheduled Match fixture teams.

select booking_id, full_name, fixture, round(total_cost) as total_cost from bookings
inner join matches on bookings.match_id = matches.match_id
inner join users on bookings.user_id = users.user_id;


-- Query 5: Display a comprehensive list of all users and their booking IDs,
-- ensuring that fans who have never bought a ticket are still listed.

SELECT users.user_id, users.full_name, bookings.booking_id
FROM users
LEFT JOIN bookings ON bookings.user_id = users.user_id;

  
-- Query 6: Find all ticket bookings where the total cost is strictly
-- higher than the average cost of all ticket bookings.

select booking_id, match_id, round(total_cost) as total_cost from bookings
where total_cost > (
    select avg(total_cost)
    from bookings
);


-- Query 7: Retrieve the top 2 most expensive matches sorted by base
-- ticket price, skipping the absolute highest premium match.
select match_id, fixture, round(base_ticket_price)
from matches
order by base_ticket_price desc
limit 2 offset 1;









