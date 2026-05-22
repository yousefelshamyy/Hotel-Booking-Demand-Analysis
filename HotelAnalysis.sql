create database HotelBookingDB;
use HotelBookingDB;

-- selecting top 10 row
select top 10 * 
from hotel_bookings;

-- 1. total number of bookings in the dataset
select count(*) 
from hotel_bookings

-- 2. number of bookings by hotel type
select hotel,count(*) 
from hotel_bookings 
group by hotel

-- 3. cancellation rate for each hotel type
select hotel , (sum(case when is_canceled = 1 then 1 else 0 end) * 100.0 / count(*)) as percentage_cancellation_rate 
from hotel_bookings 
group by hotel

-- 4. number of bookings by country
select country , count(*) 
from hotel_bookings
group by country

-- 5. top 10 countries with the highest number of bookings
select top 10 country , count(*) as top_countries
from hotel_bookings
group by country
order by top_countries DESC;

-- 6. number of bookings for each customer type
select customer_type , count(*) 
from hotel_bookings
group by customer_type

-- 7. average lead time for bookings
select avg(lead_time) as Average_LeadTime
from hotel_bookings 

-- 8. average daily rate by hotel type
select hotel , avg(adr) as ADR
from hotel_bookings
group by hotel

-- 9. total number of bookings by month
select arrival_date_month , count(*) as Number_of_bookings
from hotel_bookings
group by arrival_date_month

--10 number of bookings by market segment
select market_segment , count(*) as Number_Of_Bookings
from hotel_bookings
group by market_segment