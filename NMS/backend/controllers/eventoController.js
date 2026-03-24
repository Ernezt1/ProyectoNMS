// backend/controllers/eventoController.js

const db = require('../config/db');

// GET /api/eventos
// Filtros (query params): nodo, equipo, severidad, desde, hasta, tipo, limit
exports.getEventos = (req, res) => {
  const {
    nodo,
    equipo,
    severidad,
    desde,
    hasta,
    tipo,
    limit
  } = req.query;

  let sql = `
    SELECT ev.*,
           n.nombre AS nodo_nombre,
           e.hostname AS equipo_hostname,
           ni.nombre AS interface_nombre
    FROM evento ev
    LEFT JOIN nodo n ON ev.id_nodo = n.id_nodo
    LEFT JOIN equipo e ON ev.id_equipo = e.id_equipo
    LEFT JOIN network_interface ni ON ev.id_interface = ni.id_interface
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

  if (severidad) {
    sql += ' AND ev.severidad = ?';
    params.push(severidad);
  }

  if (tipo) {
    sql += ' AND ev.tipo_evento LIKE ?';
    params.push(`%${tipo}%`);
  }

  if (desde) {
    sql += ' AND ev.fecha >= ?';
    params.push(desde);
  }

  if (hasta) {
    sql += ' AND ev.fecha <= ?';
    params.push(hasta);
  }

  sql += ' ORDER BY ev.fecha DESC';

  const lim = Number(limit);
  if (!Number.isNaN(lim) && lim > 0 && lim <= 500) {
    sql += ' LIMIT ?';
    params.push(lim);
  }

  db.query(sql, params, (err, results) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al obtener eventos' });
    }

    res.json(results);
  });
};

// POST /api/eventos
// Body esperado:
// {
//   id_nodo?, id_equipo?, id_interface?,
//   tipo_evento, severidad?, descripcion?, origen?, fecha?,
//   generar_alerta?: boolean
// }
exports.createEvento = (req, res) => {
  const {
    id_interface = null,
    id_equipo = null,
    id_nodo = null,
    tipo_evento,
    severidad = 'INFO',
    descripcion = null,
    fecha = null,
    origen = 'MANUAL',
    generar_alerta = false
  } = req.body;

  if (!tipo_evento) {
    return res.status(400).json({ error: 'tipo_evento es requerido' });
  }

  const sql = `
    INSERT INTO evento
      (id_interface, id_equipo, id_nodo, tipo_evento, severidad, descripcion, fecha, origen)
    VALUES
      (?, ?, ?, ?, ?, ?, COALESCE(?, CURRENT_TIMESTAMP), ?)
  `;

  const params = [
    id_interface || null,
    id_equipo || null,
    id_nodo || null,
    tipo_evento,
    severidad,
    descripcion,
    fecha,
    origen
  ];

  db.query(sql, params, (err, result) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: 'Error al crear evento' });
    }

    const id_evento = result.insertId;

    // Auto-generar alerta (útil para demostrar el módulo)
    const debeCrearAlerta = Boolean(generar_alerta) || ['CRITICAL', 'MAJOR'].includes(severidad);

    if (!debeCrearAlerta) {
      return res.json({ message: 'Evento creado correctamente', id_evento });
    }

    const sqlAlerta = `
      INSERT INTO alerta (id_evento_origen, tipo_alerta, severidad, estado, descripcion)
      VALUES (?, ?, ?, 'OPEN', ?)
    `;

    db.query(sqlAlerta, [id_evento, tipo_evento, severidad, descripcion], (err2, result2) => {
      if (err2) {
        console.error(err2);
        // Si falla alerta, igual devolvemos el evento creado
        return res.json({
          message: 'Evento creado, pero no se pudo crear la alerta automáticamente',
          id_evento
        });
      }

      const id_alerta = result2.insertId;

      // Historial (id_usuario puede ser NULL si aún no usan usuarios)
      const sqlHist = `
        INSERT INTO alerta_historial (id_alerta, id_usuario, accion, comentario)
        VALUES (?, NULL, 'CREATED', 'Auto-creada desde POST /api/eventos')
      `;

      db.query(sqlHist, [id_alerta], (err3) => {
        if (err3) {
          console.error(err3);
        }

        return res.json({
          message: 'Evento creado correctamente (y alerta generada)',
          id_evento,
          id_alerta
        });
      });
    });
  });
};
