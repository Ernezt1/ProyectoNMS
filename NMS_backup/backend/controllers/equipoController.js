// backend/controllers/equipoController.js

const db = require('../config/db');

// Obtener todos los equipos
exports.getEquipos = (req, res) => {
  const sql = `
    SELECT e.*, 
           n.nombre AS nodo,
           m.nombre AS marca,
           t.nombre AS tipo
    FROM equipo e
    JOIN nodo n ON e.id_nodo = n.id_nodo
    JOIN marca m ON e.id_marca = m.id_marca
    JOIN tipo_equipo t ON e.id_tipo = t.id_tipo
  `;

  db.query(sql, (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener equipos' });
    }

    res.json(results);
  });
};

// Obtener equipo por ID
exports.getEquipoById = (req, res) => {
  const { id } = req.params;

  db.query('SELECT * FROM equipo WHERE id_equipo = ?', [id], (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener equipo' });
    }

    if (results.length === 0) {
      return res.status(404).json({ message: 'Equipo no encontrado' });
    }

    res.json(results[0]);
  });
};

// Crear equipo
exports.createEquipo = (req, res) => {
  const {
    id_nodo,
    hostname,
    ip_gestion,
    modelo,
    serial,
    id_marca,
    id_tipo,
    estado_operativo
  } = req.body;

  const sql = `
    INSERT INTO equipo 
    (id_nodo, hostname, ip_gestion, modelo, serial, id_marca, id_tipo, estado_operativo)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?)
  `;

  db.query(
    sql,
    [id_nodo, hostname, ip_gestion, modelo, serial, id_marca, id_tipo, estado_operativo],
    (err, result) => {
      if (err) {
        console.error(err);
        return res.status(500).json({ error: 'Error al crear equipo' });
      }

      res.json({ message: 'Equipo creado correctamente', id: result.insertId });
    }
  );
};

// Actualizar equipo
exports.updateEquipo = (req, res) => {
  const { id } = req.params;
  const {
    hostname,
    ip_gestion,
    modelo,
    serial,
    estado_operativo
  } = req.body;

  const sql = `
    UPDATE equipo
    SET hostname = ?, 
        ip_gestion = ?, 
        modelo = ?, 
        serial = ?, 
        estado_operativo = ?
    WHERE id_equipo = ?
  `;

  db.query(
    sql,
    [hostname, ip_gestion, modelo, serial, estado_operativo, id],
    (err, result) => {
      if (err) {
        console.error(err);
        return res.status(500).json({ error: 'Error al actualizar equipo' });
      }

      res.json({ message: 'Equipo actualizado correctamente' });
    }
  );
};

// Eliminar equipo
exports.deleteEquipo = (req, res) => {
  const { id } = req.params;

  db.query('DELETE FROM equipo WHERE id_equipo = ?', [id], (err, result) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al eliminar equipo' });
    }

    res.json({ message: 'Equipo eliminado correctamente' });
  });
};