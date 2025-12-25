--* join query
select
    u.name as Customer_name,
    v.name as Vehicle_name
from
    bookings
    inner join users as u using (user_id)
    inner join vehicles as v using (vehicle_id)
    --* exists query
select
    *
from
    vehicles
where
    status <> 'rented'
    --* where query
select
    *
from
    vehicles
where
    status <> 'rented'
    and type = 'car'
    --* group by query
select
    v.name as vehicle_name,
    count(*) as total_bookings
from
    bookings as b
    inner join vehicles as v using (vehicle_id)
group by
    v.name
having
    count(*) > 2