create database bookmyshow
use bookmyshow

create table venues(
venue_id int primary key,
venue_name varchar(50)not null,
venue_type varchar(50)not null,
city varchar(50) not null,
area varchar(20)not null,
total_capacity int not null,
screen_or_halls int not null
);
select *from venues

create table events(
event_id int primary key,
title varchar (50),
category varchar(50),
language varchar(50),
genre varchar (50),
duration_mins int,
release_or_start_date date,
critic_rating decimal
);
select*from events

create table customers(
    customer_id int primary key,
    name varchar(100),
    age int,
    gender varchar(50),
	city varchar(50),
    area varchar(50),
    signup_date date,
    membership_tier varchar(50),
	preferred_category varchar(50)
);
select*from customers
 
 create table shows(
   show_id int primary key,
   event_id int not null,
   venue_id int not null,
   show_date date not null,
   show_time time not null,
   base_price decimal(8,2) not null,
   capacity int not null,
   foreign key (event_id) references events (event_id),
   foreign key (venue_id) references venues (venue_id)
);
select*from shows


create table bookings(
   booking_id int primary key,
   customer_id int not null,
   show_id int not null,
   booking_datetime datetime not null,
   seats_booked int not null,
   total_amount decimal(10,2) not null,
   payment_mode varchar (50) not null,
   booking_status varchar(50) not null,
   foreign key (customer_id) references customers (customer_id),
   foreign key (show_id) references shows (show_id)
);
select*from bookings

create table ratings(
  rating_id int primary key,
  customer_id int not null,
  event_id int not null,
  rating int not null,
  check (rating between 1 and  5),
  review_date date ,
   foreign key (customer_id) references customers (customer_id),
   foreign key (event_id) references events (event_id)
);

select*from ratings

select count(*) from bookings;
select count(*) from customers;
select count(*) from venues;
select count(*) from shows;
select count(*) from events;
select count(*) from ratings;

select venue_name,venue_type,city,total_capacity from venues
where city in ("bangalure","mumbai")
order  by total_capacity desc;

select category,count(*) as revenue 
from events
group by category 
order by revenue desc;

select e.category,round(avg(s.base_price)) as avg_base_price
from events e join shows s 
on e.event_id=s.event_id
group by e.category
order by avg_base_price desc;




select city,count(distinct(venue_name)) as venue_spot
from venues
group by city
order by venue_spot;

select e.category,round(sum(b.total_amount),2) as revenue
from shows s join bookings b 
on s.show_id=b.show_id 
join events e on
s.event_id = e.event_id
where b.booking_status="booked"
group by e.category
order by revenue desc;






