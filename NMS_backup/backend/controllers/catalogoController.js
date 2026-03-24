// backend/controllers/catalogoController.js

const db = require('../config/db');

// Obtener marcas
exports.getMarcas = (req, res) => {
  db.query('SELECT * FROM marca', (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
};

// Obtener tipos
exports.getTipos = (req, res) => {
  db.query('SELECT * FROM tipo_equipo', (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
};