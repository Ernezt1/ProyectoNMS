// backend/controllers/interfaceController.js

const db = require('../config/db');

// Obtener todas las interfaces
exports.getInterfaces = (req, res) => {
  const sql = `
    SELECT i.*, 
           e.hostname AS equipo
    FROM network_interface i
    JOIN equipo e ON i.id_equipo = e.id_equipo
  `;

  db.query(sql, (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener interfaces' });
    }

    res.json(results);
  });
};

// Obtener interface por ID
exports.getInterfaceById = (req, res) => {
  const { id } = req.params;

  db.query(
    'SELECT * FROM network_interface WHERE id_interface = ?',
    [id],
    (err, results) => {
      if (err) {
        console.error(err);
        return res.status(500).json({ error: 'Error al obtener interface' });
      }

      if (results.length === 0) {
        return res.status(404).json({ message: 'Interface no encontrada' });
      }

      res.json(results[0]);
    }
  );
};

// Crear interface
exports.createInterface = (req, res) => {
  const {
    id_equipo,
    nombre,
    descripcion,
    velocidad,
    estado
  } = req.body;

  const sql = `
    INSERT INTO network_interface
    (id_equipo, nombre, descripcion, velocidad, estado)
    VALUES (?, ?, ?, ?, ?)
  `;

  db.query(
    sql,
    [id_equipo, nombre, descripcion, velocidad, estado],
    (err, result) => {
      if (err) {
        console.error(err);
        return res.status(500).json({ error: 'Error al crear interface' });
      }

      res.json({ message: 'Interface creada correctamente', id: result.insertId });
    }
  );
};

// Actualizar interface
exports.updateInterface = (req, res) => {
  const { id } = req.params;
  const { descripcion, velocidad, estado } = req.body;

  const sql = `
    UPDATE network_interface
    SET descripcion = ?, 
        velocidad = ?, 
        estado = ?
    WHERE id_interface = ?
  `;

  db.query(
    sql,
    [descripcion, velocidad, estado, id],
    (err, result) => {
      if (err) {
        console.error(err);
        return res.status(500).json({ error: 'Error al actualizar interface' });
      }

      res.json({ message: 'Interface actualizada correctamente' });
    }
  );
};

// Eliminar interface
exports.deleteInterface = (req, res) => {
  const { id } = req.params;

  db.query(
    'DELETE FROM network_interface WHERE id_interface = ?',
    [id],
    (err, result) => {
      if (err) {
        console.error(err);
        return res.status(500).json({ error: 'Error al eliminar interface' });
      }

      res.json({ message: 'Interface eliminada correctamente' });
    }
  );
};