// backend/controllers/nodoController.js

const db = require('../config/db');

// Obtener todos los nodos
exports.getNodos = (req, res) => {
  const sql = `
    SELECT n.*, c.nombre AS ciudad, m.nombre AS mapa
    FROM nodo n
    JOIN ciudad c ON n.id_ciudad = c.id_ciudad
    JOIN mapa_red m ON n.id_mapa = m.id_mapa
  `;

  db.query(sql, (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener nodos' });
    }

    res.json(results);
  });
};

// Obtener nodo por ID
exports.getNodoById = (req, res) => {
  const { id } = req.params;

  db.query('SELECT * FROM nodo WHERE id_nodo = ?', [id], (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener nodo' });
    }

    if (results.length === 0) {
      return res.status(404).json({ message: 'Nodo no encontrado' });
    }

    res.json(results[0]);
  });
};

// Crear nodo
exports.createNodo = (req, res) => {
  const { id_empresa, nombre, id_ciudad, id_mapa, ip_gestion, ubicacion } = req.body;

  const sql = `
    INSERT INTO nodo (id_empresa, nombre, id_ciudad, id_mapa, ip_gestion, ubicacion)
    VALUES (?, ?, ?, ?, ?, ?)
  `;

  db.query(sql, [id_empresa, nombre, id_ciudad, id_mapa, ip_gestion, ubicacion], (err, result) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al crear nodo' });
    }

    res.json({ message: 'Nodo creado correctamente', id: result.insertId });
  });
};

// Actualizar nodo
exports.updateNodo = (req, res) => {
  const { id } = req.params;
  const { nombre, ip_gestion, ubicacion } = req.body;

  const sql = `
    UPDATE nodo
    SET nombre = ?, ip_gestion = ?, ubicacion = ?
    WHERE id_nodo = ?
  `;

  db.query(sql, [nombre, ip_gestion, ubicacion, id], (err, result) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al actualizar nodo' });
    }

    res.json({ message: 'Nodo actualizado correctamente' });
  });
};

// Eliminar nodo
exports.deleteNodo = (req, res) => {
  const { id } = req.params;

  db.query('DELETE FROM nodo WHERE id_nodo = ?', [id], (err, result) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al eliminar nodo' });
    }

    res.json({ message: 'Nodo eliminado correctamente' });
  });
};