-- init.sql - Tablas iniciales para TransporteOI

-- Tabla de camiones
CREATE TABLE IF NOT EXISTS trucks (
    id SERIAL PRIMARY KEY,
    type VARCHAR(50) NOT NULL, -- tractor, jaula, chasis, etc.
    license_plate VARCHAR(20) UNIQUE NOT NULL,
    kilometers INT DEFAULT 0,
    status VARCHAR(20) DEFAULT 'available' -- available, on_trip, maintenance
);

-- Tabla de acoplados
CREATE TABLE IF NOT EXISTS trailers (
    id SERIAL PRIMARY KEY,
    type VARCHAR(50) NOT NULL, -- semiacoplado, jaula doble, acoplado, etc.
    license_plate VARCHAR(20) UNIQUE NOT NULL,
    kilometers INT DEFAULT 0,
    status VARCHAR(20) DEFAULT 'available'
);

-- Tabla de choferes
CREATE TABLE IF NOT EXISTS drivers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    license_number VARCHAR(50)
);

-- Tabla de viajes
CREATE TABLE IF NOT EXISTS trips (
    id SERIAL PRIMARY KEY,
    truck_id INT REFERENCES trucks(id),
    trailer_id INT REFERENCES trailers(id),
    driver_id INT REFERENCES drivers(id),
    origin VARCHAR(100),
    destination VARCHAR(100),
    start_date DATE,
    end_date DATE,
    fare NUMERIC(12,2),
    status VARCHAR(20) DEFAULT 'planned', -- planned, ongoing, completed
    cost NUMERIC(12,2),
    profit NUMERIC(12,2)
);
