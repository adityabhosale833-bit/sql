create database cabbooking;
use cabbooking;

create table customers (
	customer_id int primary key,
    name varchar(100),
    email varchar(100),
    registration_date date
);

create table drivers (
	driver_id int primary key,
    name varchar(100),
    phone varchar(100),
    license_no varchar(100)
);

create table cabs (
	cab_id int primary key,
    vehicle_no varchar(100),
    cab_type varchar(100),
    driver_id int,
    foreign key (driver_id) references drivers(driver_id)
);

create table bookings (
	booking_id int primary key,
    customer_id int,
    cab_id  int,
    driver_id int,
    booking_time datetime,
    pickup_location varchar(100),
    droopoff_location varchar(100),
    status varchar(20),
    cancellation_reason varchar(100),
    foreign key (customer_id) references customers(customer_id),
    foreign key (cab_id) references cabs (cab_id),
    foreign key (driver_id) references drivers (driver_id)
);

create table TripDetails (
	trip_id int primary key,
    booking_id int,
    trip_start_time datetime,
    trip_end_time datetime,
    distance_km decimal(6,2),
    fare decimal(10,2),
    foreign key (booking_id) references bookings(booking_id)
);

create table feedback (
	feedback_id int primary key,
    booking_id int,
    rating decimal(2,1),
    comments varchar(100),
    feedback_time datetime,
    foreign key (booking_id) references bookings(booking_id)
);

INSERT INTO Customers VALUES
  (1, 'Anjali Sharma', 'anjali.sharma@email.com', '2024-01-10'),
  (2, 'Rohit Verma', 'rohit.verma@email.com', '2024-01-15'),
  (3, 'Priya Singh', 'priya.singh@email.com', '2024-02-02'),
  (4, 'Amit Patel', 'amit.patel@email.com', '2024-02-12'),
  (5, 'Sneha Iyer', 'sneha.iyer@email.com', '2024-03-01');
  
  INSERT INTO Drivers VALUES
  (101, 'Sunil Kumar', '9000000001', 'DL202001'),
  (102, 'Seema Reddy', '9000000002', 'DL202002'),
  (103, 'Rajesh Yadav', '9000000003', 'DL202003'),
  (104, 'Rakesh Nair', '9000000004', 'DL202004'),
  (105, 'Meena Sharma', '9000000005', 'DL202005');
  select * from drivers;
  
   INSERT INTO Cabs VALUES
  (201, 'MH01AB1234', 'Sedan', 101),
  (202, 'DL01BC2345', 'SUV', 102),
  (203, 'KA01DE3456', 'Sedan', 103),
  (204, 'GJ01FG4567', 'Hatchback', 104),
  (205, 'TN01HI5678', 'SUV', 105);
 
INSERT INTO Bookings VALUES
  (301, 1, 201, 101, '2025-07-28 09:00:00', 'Connaught Place', 'Airport', 'Completed', NULL),
  (302, 2, 202, 102, '2025-07-29 13:30:00', 'MG Road', 'Cyber City', 'Cancelled', 'Changed plans'),
  (303, 3, 202, 102, '2025-07-29 18:00:00', 'Home', 'Market', 'Completed', NULL),
  (304, 5, 203, 103, '2025-07-30 09:45:00', 'Powai', 'Thane', 'Completed', NULL),
  (305, 4, 204, 104, '2025-07-30 11:00:00', 'Gandhinagar', 'Ahmedabad', 'Completed', NULL);

INSERT INTO TripDetails VALUES
  (401, 301, '2025-07-28 09:10:00', '2025-07-28 09:50:00', 18.5, 450.00),
  (402, 303, '2025-07-29 18:05:00', '2025-07-29 18:20:00', 4.2, 120.00),
  (403, 304, '2025-07-30 09:55:00', '2025-07-30 10:45:00', 22.0, 500.00),
  (404, 305, '2025-07-30 11:05:00', '2025-07-30 11:55:00', 25.7, 630.00);


INSERT INTO Feedback VALUES
  (501, 301, 4.2, 'Smooth ride!', '2025-07-28 10:00:00'),
  (502, 303, 2.8, 'Driver was late', '2025-07-29 18:25:00'),
  (503, 304, 5.0, 'Excellent service', '2025-07-30 10:50:00'),
  (504, 305, 3.0, 'Cab was not clean', '2025-07-30 12:00:00');
  
  select customer_id status from bookings where status='completed';
  select * from feedback where rating<4;
  select * from customers;
  
SELECT DISTINCT c.customer_id, c.name 
FROM Customers c
JOIN Bookings b  ON c.customer_id = b.customer_id
WHERE b.status ='Completed';

SELECT f.feedback_id, c.name AS customer, f.rating, f.comments
FROM Feedback f
JOIN Bookings b ON f.booking_id = b.booking_id
JOIN Customers c ON b.customer_id = c.customer_id where f.rating <4;

SELECT customer_id,SUM(fare) AS total_fare
FROM bookings
WHERE booking_status = 'Completed' GROUP BY  customer_id;
select c.customer_id, c.name, sum(t.fare) as total_fare
from customers c
join bookings b on c.customer_id =b.customer_id
join tripdetails t on b.booking_id= t.booking_id
where b.status = 'completed'
group by c.customer_id,c.name;
  
 select d.name as driver_name,c.cab_id 
 from drivers d 
 join cabs c on d.driver_id= c.driver_id;
 
 select c.cab_type,sum(t.fare) as total_revenue
 from cabs c
 join bookings b on c.cab_id=b.cab_id
 join tripdetails t on b.booking_id=t.booking_id
 where b.status ='completed'
 group by c.cab_type
 order by total_revenue desc limit 2;
  
  select b.pickup_location, avg(t.distance_km) as avg_distance
  from bookings b
  join tripdetails t on b.booking_id = t.booking_id
  where b.status = 'completed'
  group by pickup_location;
  
SELECT d.driver_id, d.name, AVG(f.rating) AS avg_rating
FROM Drivers d
JOIN Bookings b ON d.driver_id = b.driver_id
JOIN Feedback f ON b.booking_id = f.booking_id
GROUP BY d.driver_id, d.name
ORDER BY avg_rating ASC
LIMIT 1;

 
 desc bookings;