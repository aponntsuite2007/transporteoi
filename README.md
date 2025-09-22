# 🚀 Proyecto TransporteOI - Setup Backend con Docker

Este documento explica cómo levantar el entorno backend con **Node.js + Express + PostgreSQL en Docker**.

---

## 📦 Requisitos previos
1. Instalar **Docker Desktop** y tenerlo corriendo.
2. Instalar **Node.js** (v18 o superior).
3. Instalar **npm** (ya viene con Node).

---

## ▶️ Pasos para levantar el backend

### 1. Clonar o preparar carpetas del proyecto
```powershell
cd C:\transporteoi
mkdir backend frontend db
```

### 2. Crear el archivo `docker-compose.yml` en la raíz del proyecto
```yaml
version: '3.9'

services:
  db:
    image: postgres:15
    container_name: transporteoi_db
    environment:
      POSTGRES_USER: admin
      POSTGRES_PASSWORD: admin123
      POSTGRES_DB: transporteoi
    ports:
      - "5432:5432"
    volumes:
      - ./db:/docker-entrypoint-initdb.d
```

### 3. Crear el archivo `db/init.sql` con el esquema inicial
```sql
CREATE TABLE IF NOT EXISTS viajes (
    id SERIAL PRIMARY KEY,
    origen VARCHAR(100),
    destino VARCHAR(100),
    fecha DATE,
    costo DECIMAL
);
```

### 4. Inicializar el backend
```powershell
cd backend
npm init -y
npm install express pg pg-format dotenv
```

Crear `server.js` dentro de `backend`:

```js
const express = require("express");
const { Pool } = require("pg");
require("dotenv").config();

const app = express();
const port = 3000;

const pool = new Pool({
  user: "admin",
  host: "db",
  database: "transporteoi",
  password: "admin123",
  port: 5432,
});

app.get("/", (req, res) => {
  res.send("Servidor funcionando 🚀");
});

app.listen(port, () => {
  console.log(`Servidor corriendo en http://localhost:${port}`);
});
```

### 5. Levantar Docker y el servidor
```powershell
cd C:\transporteoi
docker-compose up -d
```

Verificar que el contenedor está corriendo:
```powershell
docker ps
```

### 6. Probar el backend
En otra terminal:
```powershell
cd backend
node server.js
```

Abrir en navegador 👉 [http://localhost:3000](http://localhost:3000)

---

## ✅ Resultado esperado
- Docker levanta PostgreSQL con la base `transporteoi` y tabla `viajes`.
- El backend responde en `http://localhost:3000` con el mensaje:
  ```
  Servidor funcionando 🚀
  ```

---

## 🔧 Comandos útiles
- Apagar contenedores:
```powershell
docker-compose down
```
- Ver logs de la DB:
```powershell
docker logs transporteoi_db
```
