use ola_analysis;

-- Q.1 How many total rides were requested, and how many completed vs cancelled (overall)?

select 
	COUNT(*) AS booking_status,
    SUM(CASE WHEN booking_status='Success' THEN 1 ELSE 0 END) AS complete_rides,
    SUM(CASE WHEN booking_status='Cancelled by Driver' THEN 1 ELSE 0 END) AS cancelled_by_driver,
	SUM(CASE WHEN booking_status='Cancelled by Customer' THEN 1 ELSE 0 END) AS cancelled_by_customer
FROM ola;	

-- Q.2 What is the count of rides per payment method ( Cash, Card, UPI,wallect, unknown)?

select 
	COUNT(*) AS payment_method,
    SUM(CASE WHEN payment_method = 'Cash' THEN 1 ELSE 0 END) AS Cash_Payment,
    SUM(CASE WHEN payment_method = 'Card' THEN 1 ELSE 0 END) AS Card_Payment,
    SUM(CASE WHEN payment_method = 'UPI' THEN 1 ELSE 0 END) AS UPI_Payment,
    SUM(CASE WHEN payment_method = 'Wallet' THEN 1 ELSE 0 END) AS Wallet_Payment,
    SUM(CASE WHEN payment_method = 'Unknown' THEN 1 ELSE 0 END) AS Unknown_Payment
FROM ola;

-- Q.3 What is the average booking_value per ride (only completed rides)?
SELECT AVG(booking_value) AS avg_booking_value
FROM ola
WHERE booking_status = 'Success';



-- Q.4 Retrieve all bookings that were cancelled by the customer.
SELECT *
FROM ola
WHERE cancelled__by_customer = 1;

-- q.5  Get all completed rides (cancelled_flag = 0 AND incomplete_flag = 0).
SELECT *
FROM ola
WHERE cancelled_flag = 0
  AND incomplete_flag = 0;

-- Q.6  Find all bookings made on weekends.
SELECT *
FROM ola
WHERE isweekend = 1;

-- Q.7 Show the total number of bookings for each vehicle type.
SELECT vehicle_type, COUNT(*) AS total_bookings
FROM ola
GROUP BY vehicle_type;

-- Q.8  List bookings where driver rating is below 3.0.
SELECT booking_id, driver_ratings
FROM ola
WHERE driver_ratings < 3.0;

-- Q.9 Calculate total booking value per customer and rank customers by spend.
SELECT customer_id,
       SUM(booking_value) AS total_spent,
       RANK() OVER (ORDER BY SUM(booking_value) DESC) AS spending_rank
FROM ola
GROUP BY customer_id;

-- Q.10 Find peak-hour ride cancellation rate.
SELECT 
    peakhour_flag,
    SUM(cancelled_flag) / COUNT(*) AS cancellation_rate
FROM ola
GROUP BY peakhour_flag;

-- q.11 Compare average fare per km for long-distance vs normal rides.
SELECT longdistance_flag,
       AVG(fare_per_km) AS avg_fare
FROM ola
GROUP BY longdistance_flag;

-- Q.12 Find the top 5 customers with the highest average ride distance.
SELECT customer_id,
       AVG(ride_distance) AS avg_distance
FROM ola
GROUP BY customer_id
ORDER BY avg_distance DESC
LIMIT 5;

-- Q.13 Calculate the hourly booking trend (total bookings per hour).
SELECT hour,
       COUNT(*) AS total_bookings
FROM ola
GROUP BY hour
ORDER BY hour;

-- Q.14 Identify which locations have the highest cancellation rate.
SELECT pickup_location,
       SUM(cancelled_flag) / COUNT(*) AS cancel_rate
FROM ola
GROUP BY pickup_location
ORDER BY cancel_rate DESC;

-- Q.15 Find high-value rides that were cancelled by customers.
SELECT booking_id, customer_id, booking_value, highvalueride
FROM ola
WHERE highvalueride = 1
  AND cancelled__by_customer = 1;
  
  











    


