// backend/controllers/dashboardController.js

const db = require('../config/db');

// GET /api/dashboard/summary
exports.getSummary = (req, res) => {
  const sql = `
    SELECT
      (SELECT COUNT(*) FROM nodo) AS total_nodos,
      (SELECT COUNT(*) FROM equipo) AS total_equipos,
      (SELECT COUNT(*) FROM alerta WHERE estado = 'OPEN') AS alertas_open,
      (SELECT COUNT(*) FROM alerta WHERE estado = 'OPEN' AND severidad = 'CRITICAL') AS alertas_critical
  `;

  db.query(sql, (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener resumen' });
    }

    res.json(results[0]);
  });
};
