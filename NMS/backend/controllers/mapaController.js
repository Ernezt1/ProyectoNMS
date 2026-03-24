// backend/controllers/mapaController.js

const db = require('../config/db');

// Obtener todos los mapas
exports.getMapas = (req, res) => {
  const sql = `
    SELECT m.*, e.nombre AS empresa
    FROM mapa_red m
    JOIN empresa e ON m.id_empresa = e.id_empresa
  `;

  db.query(sql, (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener mapas' });
    }

    res.json(results);
  });
};

// Crear mapa
exports.createMapa = (req, res) => {
  const { id_empresa, nombre, descripcion } = req.body;

  const sql = `
    INSERT INTO mapa_red (id_empresa, nombre, descripcion)
    VALUES (?, ?, ?)
  `;

  db.query(sql, [id_empresa, nombre, descripcion], (err, result) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: err.message });
    }

    res.json({ message: 'Mapa creado correctamente', id: result.insertId });
  });
};