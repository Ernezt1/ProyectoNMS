// backend/controllers/ciudadController.js

const db = require('../config/db');

// Obtener todas las ciudades
exports.getCiudades = (req, res) => {
  const sql = `
    SELECT c.*, e.nombre AS empresa
    FROM ciudad c
    JOIN empresa e ON c.id_empresa = e.id_empresa
  `;

  db.query(sql, (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener ciudades' });
    }

    res.json(results);
  });
};

// Obtener ciudad por ID
exports.getCiudadById = (req, res) => {
  const { id } = req.params;

  db.query('SELECT * FROM ciudad WHERE id_ciudad = ?', [id], (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener ciudad' });
    }

    if (results.length === 0) {
      return res.status(404).json({ message: 'Ciudad no encontrada' });
    }

    res.json(results[0]);
  });
};

// Crear ciudad
exports.createCiudad = (req, res) => {
  const { id_empresa, nombre } = req.body;

  const sql = `
    INSERT INTO ciudad (id_empresa, nombre)
    VALUES (?, ?)
  `;

  db.query(sql, [id_empresa, nombre], (err, result) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al crear ciudad' });
    }

    res.json({ message: 'Ciudad creada correctamente', id: result.insertId });
  });
};

// Actualizar ciudad
exports.updateCiudad = (req, res) => {
  const { id } = req.params;
  const { nombre } = req.body;

  const sql = `
    UPDATE ciudad
    SET nombre = ?
    WHERE id_ciudad = ?
  `;

  db.query(sql, [nombre, id], (err, result) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al actualizar ciudad' });
    }

    res.json({ message: 'Ciudad actualizada correctamente' });
  });
};

// Eliminar ciudad
exports.deleteCiudad = (req, res) => {
  const { id } = req.params;

  db.query('DELETE FROM ciudad WHERE id_ciudad = ?', [id], (err, result) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al eliminar ciudad' });
    }

    res.json({ message: 'Ciudad eliminada correctamente' });
  });
};