-- create the salon database
CREATE DATABASE salon;

-- connect to the salon database
\c salon

-- create customers table
CREATE TABLE IF NOT EXISTS customers(
  customer_id SERIAL PRIMARY KEY,
  phone VARCHAR UNIQUE,
  name VARCHAR
);

-- create services table
CREATE TABLE IF NOT EXISTS services(
  service_id SERIAL PRIMARY KEY,
  name VARCHAR
);

-- create appointments table
CREATE TABLE IF NOT EXISTS appointments(
  appointment_id SERIAL PRIMARY KEY,
  customer_id INT REFERENCES customers(customer_id),
  service_id INT REFERENCES services(service_id),
  time VARCHAR
);

-- insert at least 3 services
INSERT INTO services(service_id, name) VALUES (1, 'cut');
INSERT INTO services(name) VALUES ('color');
INSERT INTO services(name) VALUES ('perm');