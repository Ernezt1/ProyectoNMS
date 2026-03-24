// backend/controllers/alertaController.js

const db = require('../config/db');

// GET /api/alertas
// Filtros: nodo, equipo, tipo, severidad, estado, desde, hasta, limit
exports.getAlertas = (req, res) => {
  const {
    nodo,
    equipo,
    tipo,
    severidad,
    estado,
    desde,
    hasta,
    limit
  } = req.query;

  let sql = `
    SELECT a.*,
           ev.fecha AS evento_fecha,
           ev.tipo_evento,
           ev.id_nodo,
           ev.id_equipo,
           n.nombre AS nodo_nombre,
           e.hostname AS equipo_hostname
    FROM alerta a
    JOIN evento ev ON a.id_evento_origen = ev.id_evento
    LEFT JOIN nodo n ON ev.id_nodo = n.id_nodo
    LEFT JOIN equipo e ON ev.id_equipo = e.id_equipo
    WHERE 1=1
  `;

  const params = [];

  if (nodo) {
    sql += ' AND ev.id_nodo = ?';
    params.push(Number(nodo));
  }

  if (equipo) {
    sql += ' AND ev.id_equipo = ?';
    params.push(Number(equipo));
  }

  if (tipo) {
    sql += ' AND a.tipo_alerta LIKE ?';
    params.push(`%${tipo}%`);
  }

  if (severidad) {
    sql += ' AND a.severidad = ?';
    params.push(severidad);
  }

  if (estado) {
    sql += ' AND a.estado = ?';
    params.push(estado);
  }

  if (desde) {
    sql += ' AND a.created_at >= ?';
    params.push(desde);
  }

  if (hasta) {
    sql += ' AND a.created_at <= ?';
    params.push(hasta);
  }

  sql += ' ORDER BY a.created_at DESC';

  const lim = Number(limit);
  if (!Number.isNaN(lim) && lim > 0 && lim <= 500) {
    sql += ' LIMIT ?';
    params.push(lim);
  }

  db.query(sql, params, (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener alertas' });
    }

    res.json(results);
  });
};

// PUT /api/alertas/:id
// Body: { accion: 'ACK' | 'RESOLVED', comentario?: string, id_usuario?: number }
exports.updateAlerta = (req, res) => {
  const { id } = req.params;
  const { accion, comentario = null, id_usuario = null } = req.body;

  const accionNorm = (accion || '').toString().toUpperCase();
  if (!['ACK', 'RESOLVED'].includes(accionNorm)) {
    return res.status(400).json({ error: "accion debe ser 'ACK' o 'RESOLVED'" });
  }

  // Construir update
  let sqlUpdate = 'UPDATE alerta SET ';
  const paramsUpdate = [];

  if (accionNorm === 'ACK') {
    sqlUpdate += "estado = 'ACK', ack_at = CURRENT_TIMESTAMP, ack_by = ? ";
    paramsUpdate.push(id_usuario || null);
  }

  if (accionNorm === 'RESOLVED') {
    sqlUpdate += "estado = 'RESOLVED', resolved_at = CURRENT_TIMESTAMP, resolved_by = ? ";
    paramsUpdate.push(id_usuario || null);
  }

  sqlUpdate += 'WHERE id_alerta = ?';
  paramsUpdate.push(Number(id));

  db.query(sqlUpdate, paramsUpdate, (err, result) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al actualizar alerta' });
    }

    // Registrar historial
    const sqlHist = `
      INSERT INTO alerta_historial (id_alerta, id_usuario, accion, comentario)
      VALUES (?, ?, ?, ?)
    `;

    db.query(
      sqlHist,
      [Number(id), id_usuario || null, accionNorm, comentario],
      (err2) => {
        if (err2) {
          console.error(err2);
        }

        res.json({ message: `Alerta actualizada a ${accionNorm}` });
      }
    );
  });
};

// GET /api/alertas/:id/historial
exports.getHistorial = (req, res) => {
  const { id } = req.params;

  const sql = `
    SELECT h.*
    FROM alerta_historial h
    WHERE h.id_alerta = ?
    ORDER BY h.fecha DESC
  `;

  db.query(sql, [Number(id)], (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener historial' });
    }

    res.json(results);
  });
};
