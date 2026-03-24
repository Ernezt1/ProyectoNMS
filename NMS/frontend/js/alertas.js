const API_ALERTAS = 'http://localhost:3000/api/alertas';
const API_NODOS = 'http://localhost:3000/api/nodos';
const API_EQUIPOS = 'http://localhost:3000/api/equipos';

document.addEventListener('DOMContentLoaded', () => {
  cargarSelects();
  // Por defecto mostrar OPEN
  document.getElementById('filtroEstado').value = 'OPEN';
  cargarAlertas();

  document.getElementById('btnFiltrar').addEventListener('click', cargarAlertas);
  document.getElementById('btnLimpiar').addEventListener('click', limpiarFiltros);
  document.getElementById('cerrarHistorial').addEventListener('click', cerrarHistorial);
});

function limpiarFiltros() {
  document.getElementById('filtroNodo').value = '';
  document.getElementById('filtroEquipo').value = '';
  document.getElementById('filtroTipo').value = '';
  document.getElementById('filtroSeveridad').value = '';
  document.getElementById('filtroEstado').value = 'OPEN';
  document.getElementById('desde').value = '';
  document.getElementById('hasta').value = '';
  cerrarHistorial();
  cargarAlertas();
}

function cerrarHistorial() {
  document.getElementById('historialPanel').style.display = 'none';
  document.getElementById('historialLista').innerHTML = '';
  document.getElementById('historialId').textContent = '';
}

function cargarSelects() {
  fetch(API_NODOS)
    .then(r => r.json())
    .then(data => {
      const select = document.getElementById('filtroNodo');
      select.innerHTML = '<option value="">Todos los nodos</option>';
      data.forEach(n => {
        const o = document.createElement('option');
        o.value = n.id_nodo;
        o.textContent = `${n.id_nodo} - ${n.nombre}`;
        select.appendChild(o);
      });
    })
    .catch(err => console.error('Error cargando nodos:', err));

  fetch(API_EQUIPOS)
    .then(r => r.json())
    .then(data => {
      const select = document.getElementById('filtroEquipo');
      select.innerHTML = '<option value="">Todos los equipos</option>';
      data.forEach(e => {
        const o = document.createElement('option');
        o.value = e.id_equipo;
        o.textContent = `${e.id_equipo} - ${e.hostname}`;
        select.appendChild(o);
      });
    })
    .catch(err => console.error('Error cargando equipos:', err));
}

function buildQuery() {
  const params = new URLSearchParams();

  const nodo = document.getElementById('filtroNodo').value;
  const equipo = document.getElementById('filtroEquipo').value;
  const tipo = document.getElementById('filtroTipo').value.trim();
  const severidad = document.getElementById('filtroSeveridad').value;
  const estado = document.getElementById('filtroEstado').value;
  const desde = document.getElementById('desde').value;
  const hasta = document.getElementById('hasta').value;

  if (nodo) params.set('nodo', nodo);
  if (equipo) params.set('equipo', equipo);
  if (tipo) params.set('tipo', tipo);
  if (severidad) params.set('severidad', severidad);
  if (estado) params.set('estado', estado);
  if (desde) params.set('desde', `${desde} 00:00:00`);
  if (hasta) params.set('hasta', `${hasta} 23:59:59`);

  params.set('limit', '200');

  return params.toString();
}

function cargarAlertas() {
  const q = buildQuery();
  fetch(`${API_ALERTAS}?${q}`)
    .then(r => r.json())
    .then(data => {
      const tbody = document.querySelector('#tablaAlertas tbody');
      tbody.innerHTML = '';

      data.forEach(a => {
        const tr = document.createElement('tr');
        tr.innerHTML = `
          <td>${a.id_alerta}</td>
          <td>${formatDate(a.created_at)}</td>
          <td>${a.nodo_nombre || '-'}</td>
          <td>${a.equipo_hostname || '-'}</td>
          <td>${a.tipo_alerta}</td>
          <td><span class="badge sev-${(a.severidad || 'INFO').toLowerCase()}">${a.severidad}</span></td>
          <td><span class="badge state-${(a.estado || 'OPEN').toLowerCase()}">${a.estado}</span></td>
          <td class="actions"></td>
        `;

        const actionsTd = tr.querySelector('.actions');

        // Botón historial
        const btnHist = document.createElement('button');
        btnHist.textContent = 'Historial';
        btnHist.className = 'btn-secondary';
        btnHist.addEventListener('click', () => verHistorial(a.id_alerta));
        actionsTd.appendChild(btnHist);

        // ACK
        const btnAck = document.createElement('button');
        btnAck.textContent = 'ACK';
        btnAck.disabled = a.estado !== 'OPEN';
        btnAck.addEventListener('click', () => cambiarEstado(a.id_alerta, 'ACK'));
        actionsTd.appendChild(btnAck);

        // RESOLVED
        const btnRes = document.createElement('button');
        btnRes.textContent = 'RESOLVED';
        btnRes.disabled = !['OPEN', 'ACK'].includes(a.estado);
        btnRes.addEventListener('click', () => cambiarEstado(a.id_alerta, 'RESOLVED'));
        actionsTd.appendChild(btnRes);

        tbody.appendChild(tr);
      });
    })
    .catch(err => console.error('Error cargando alertas:', err));
}

function cambiarEstado(id, accion) {
  const comentario = prompt(`Comentario opcional para ${accion}:`, '');

  fetch(`${API_ALERTAS}/${id}`, {
    method: 'PUT',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ accion, comentario })
  })
    .then(r => r.json())
    .then(resp => {
      alert(resp.message || 'Actualizado');
      cargarAlertas();
    })
    .catch(err => {
      console.error('Error actualizando alerta:', err);
      alert('Error actualizando alerta (ver consola)');
    });
}

function verHistorial(id) {
  fetch(`${API_ALERTAS}/${id}/historial`)
    .then(r => r.json())
    .then(data => {
      const panel = document.getElementById('historialPanel');
      const lista = document.getElementById('historialLista');
      document.getElementById('historialId').textContent = `#${id}`;

      lista.innerHTML = '';
      data.forEach(h => {
        const li = document.createElement('li');
        li.textContent = `${formatDate(h.fecha)} - ${h.accion}${h.comentario ? ' - ' + h.comentario : ''}`;
        lista.appendChild(li);
      });

      panel.style.display = 'block';
    })
    .catch(err => console.error('Error cargando historial:', err));
}

function formatDate(value) {
  if (!value) return '';
  const d = new Date(value);
  if (Number.isNaN(d.getTime())) return value;
  return d.toLocaleString();
}
