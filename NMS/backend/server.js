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
// Servir FRONTEND
// ==========================
app.use(express.static(path.join(__dirname, '../frontend')));

// ==========================
// Conexión a Base de Datos
// ==========================
require('./config/db');

// ==========================
// SNMP Monitoring (seguro)
// ==========================
try {
  require('./monitoring/snmpTest');
  console.log("🛰️ SNMP Monitor iniciado correctamente");
} catch (err) {
  console.log("⚠️ Error iniciando SNMP:", err.message);
}

// ==========================
// Importar Rutas API
// ==========================
const nodoRoutes = require('./routes/nodoRoutes');
const ciudadRoutes = require('./routes/ciudadRoutes');
const equipoRoutes = require('./routes/equipoRoutes');
const interfaceRoutes = require('./routes/interfaceRoutes');
const mapaRoutes = require('./routes/mapaRoutes');
const catalogoRoutes = require('./routes/catalogoRoutes');
const eventoRoutes = require('./routes/eventoRoutes');
const alertaRoutes = require('./routes/alertaRoutes');
const dashboardRoutes = require('./routes/dashboardRoutes');

// ==========================
// Registrar Rutas API
// ==========================
app.use('/api/nodos', nodoRoutes);
app.use('/api/ciudades', ciudadRoutes);
app.use('/api/equipos', equipoRoutes);
app.use('/api/interfaces', interfaceRoutes);
app.use('/api/mapas', mapaRoutes);
app.use('/api', catalogoRoutes);
app.use('/api/eventos', eventoRoutes);
app.use('/api/alertas', alertaRoutes);
app.use('/api/dashboard', dashboardRoutes);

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
  console.log(`🚀 Servidor corriendo en http://localhost:${PORT}`);
});