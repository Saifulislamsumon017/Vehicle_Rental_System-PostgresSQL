-- ==============================
-- Created Table for USERS
-- ==============================
CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  role VARCHAR(20) NOT NULL CHECK (role IN ('admin', 'customer')),
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  password VARCHAR(200) NOT NULL,
  phone VARCHAR(20) NOT NULL
);


-- ==============================
-- Created Table for VEHICLES
-- ==============================
CREATE TABLE vehicles (
  vehicle_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  type VARCHAR(20) NOT NULL CHECK (type IN ('car', 'bike', 'truck')),
  model VARCHAR(50) NOT NULL,
  registration_number VARCHAR(50) UNIQUE NOT NULL,
  price_per_day DECIMAL(10,2) NOT NULL,
  availability_status VARCHAR(30) NOT NULL CHECK (availability_status IN ('available', 'rented', 'maintenance'))
);



-- ==============================
-- Created Table for BOOKINGS
-- ==============================
CREATE TABLE bookings (
  booking_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL,
  vehicle_id INTEGER NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  booking_status VARCHAR(30) NOT NULL CHECK (booking_status IN ('pending', 'confirmed', 'completed', 'cancelled')),
  total_cost DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
);



-- Query 1: JOIN

SELECT b.booking_id, u.name AS customer_name, v.name AS vehicle_name, 
       b.start_date, b.end_date, b.booking_status, b.total_cost
FROM bookings b
INNER JOIN users u ON b.user_id = u.user_id
INNER JOIN vehicles v ON b.vehicle_id = v.vehicle_id;



-- Query 2: NOT EXISTS

SELECT * 
FROM vehicles v
WHERE NOT EXISTS (
    SELECT 1 
    FROM bookings b
    WHERE b.vehicle_id = v.vehicle_id
);


-- Query 3: WHERE

SELECT * 
FROM vehicles
WHERE type = 'car' AND availability_status = 'available';


-- Query 4: GROUP BY & HAVING
SELECT 
    v.vehicle_id,
    v.name AS vehicle_name,
    COUNT(b.booking_id) AS total_bookings
FROM vehicles v
JOIN bookings b 
    ON v.vehicle_id = b.vehicle_id
GROUP BY 
    v.vehicle_id, v.name
HAVING 
    COUNT(b.booking_id) > 2;






