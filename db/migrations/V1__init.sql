-- V1__init.sql - migración inicial (multi-tenant simplificada)
CREATE SCHEMA IF NOT EXISTS public;

CREATE TABLE IF NOT EXISTS empresas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre VARCHAR(255) NOT NULL,
  cuit VARCHAR(32) UNIQUE,
  activa BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS choferes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID REFERENCES empresas(id) ON DELETE CASCADE,
  nombre VARCHAR(255),
  dni VARCHAR(32),
  licencia VARCHAR(64),
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS vehiculos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID REFERENCES empresas(id) ON DELETE CASCADE,
  tipo VARCHAR(50),
  marca VARCHAR(100),
  modelo VARCHAR(100),
  anio INT,
  hp INT,
  patente VARCHAR(30) UNIQUE,
  centro_costo VARCHAR(50),
  kms_acoplado BIGINT DEFAULT 0,
  vida_util_km BIGINT,
  amortizacion_mensual NUMERIC(12,2),
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS viajes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  empresa_id UUID REFERENCES empresas(id),
  chofer_id UUID REFERENCES choferes(id),
  vehiculo_id UUID REFERENCES vehiculos(id),
  origen VARCHAR(255),
  destino VARCHAR(255),
  fecha_salida TIMESTAMP,
  fecha_llegada TIMESTAMP,
  kms NUMERIC(10,2),
  combustible_consumido NUMERIC(10,2),
  status VARCHAR(30) DEFAULT 'planificado',
  created_at TIMESTAMP DEFAULT now()
);

-- seed demo
INSERT INTO empresas (id,nombre,cuit) VALUES ('00000000-0000-0000-0000-000000000001','Demo Transportes Ganaderos','30-12345678-9')
ON CONFLICT DO NOTHING;
