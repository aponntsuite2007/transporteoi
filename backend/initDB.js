// initDB.js - Crear tablas iniciales
import pool from './db.js';

async function initDB() {
  try {
    // Tabla de camiones
    await pool.query(`
      CREATE TABLE IF NOT EXISTS trucks (
        id SERIAL PRIMARY KEY,
        type VARCHAR(50) NOT NULL, -- tractor, semiacoplado, jaula, jaula doble, chasis, acoplado
        license_plate VARCHAR(20) UNIQUE NOT NULL,
        kilometers BIGINT DEFAULT 0,
        status VARCHAR(20) DEFAULT 'available'
      );
    `);

    // Tabla de acoplados
    await pool.query(`
      CREATE TABLE IF NOT EXISTS trailers (
        id SERIAL PRIMARY KEY,
        truck_id INT REFERENCES trucks(id),
        type VARCHAR(50), -- semiacoplado, jaula, jaula doble, acoplado
        kilometers BIGINT DEFAULT 0,
        status VARCHAR(20) DEFAULT 'available'
      );
    `);

    // Tabla de viajes
    await pool.query(`
      CREATE TABLE IF NOT EXISTS trips (
        id SERIAL PRIMARY KEY,
        truck_id INT REFERENCES trucks(id),
        trailer_id INT REFERENCES trailers(id),
        driver_name VARCHAR(100),
        start_date DATE,
        end_date DATE,
        origin VARCHAR(100),
        destination VARCHAR(100),
        fuel_cost NUMERIC(10,2) DEFAULT 0,
        tolls NUMERIC(10,2) DEFAULT 0,
        maintenance NUMERIC(10,2) DEFAULT 0,
        total_cost NUMERIC(10,2) DEFAULT 0,
        revenue NUMERIC(10,2) DEFAULT 0
      );
    `);

    console.log('✅ Tablas creadas correctamente');
    process.exit(0);
  } catch (err) {
    console.error('❌ Error al crear las tablas:', err);
    process.exit(1);
  }
}

initDB();
