

  -- query__1

select users.name as customer_name ,
vehicles.vehicle_name as vehicle_name
from bookings
inner join users on bookings.user_id = users.id
inner join vehicles on bookings.vehicle_id = vehicles.id

-- query__2

select * from vehicles
where not exists(
  select 1
  from bookings
  where bookings.vehicle_id = vehicles.id
)

  -- query__3

select * from vehicles
  where vehicles.vehicle_type = 'car'
and not exists(
  select 1
  from bookings
  where bookings.vehicle_id = vehicles.id
)

-- query__4

select vehicles.vehicle_name ,count(*)
  from vehicles
inner join bookings on bookings.vehicle_id = vehicles.id
group by vehicles.vehicle_name
having count(*) >2;
