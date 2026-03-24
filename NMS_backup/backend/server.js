// backend/server.js

require('dotenv').config();
const express = require('express');
const cors = require('cors');
const path = require('path');

const app = express();

// ==========================
// Middlewares
// ==========================
app.use(cors());
app.use(express.json());

// ==========================
// Servir FRONTEND (IMPORTANTE)
// ==========================
app.use(express.static(path.join(__dirname, '../frontend')));

// ==========================
// Conexión a Base de Datos
// ==========================
require('./config/db');

// ==========================
// Importar Rutas API
// ==========================
const nodoRoutes = require('./routes/nodoRoutes');
const ciudadRoutes = require('./routes/ciudadRoutes');
const equipoRoutes = require('./routes/equipoRoutes');
const interfaceRoutes = require('./routes/interfaceRoutes');
const mapaRoutes = require('./routes/mapaRoutes');
const catalogoRoutes = require('./routes/catalogoRoutes');

// ==========================
// Registrar Rutas API
// ==========================
app.use('/api/nodos', nodoRoutes);
app.use('/api/ciudades', ciudadRoutes);
app.use('/api/equipos', equipoRoutes);
app.use('/api/interfaces', interfaceRoutes);
app.use('/api/mapas', mapaRoutes);
app.use('/api', catalogoRoutes);

// ==========================
// Ruta principal → index.html
// ==========================
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, '../frontend/index.html'));
});

// ==========================
// Levantar servidor
// ==========================
const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log(`Servidor corriendo en http://localhost:${PORT}`);
});