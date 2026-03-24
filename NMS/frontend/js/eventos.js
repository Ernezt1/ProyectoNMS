const API_EVENTOS = 'http://localhost:3000/api/eventos';
const API_NODOS = 'http://localhost:3000/api/nodos';
const API_EQUIPOS = 'http://localhost:3000/api/equipos';

document.addEventListener('DOMContentLoaded', () => {
  cargarSelects();
  cargarEventos();

  document.getElementById('btnFiltrar').addEventListener('click', () => cargarEventos());
  document.getElementById('btnLimpiar').addEventListener('click', limpiarFiltros);

  document.getElementById('formEvento').addEventListener('submit', crearEvento);
});

function limpiarFiltros() {
  document.getElementById('filtroNodo').value = '';
  document.getElementById('filtroEquipo').value = '';
  document.getElementById('filtroSeveridad').value = '';
  document.getElementById('desde').value = '';
  document.getElementById('hasta').value = '';
  cargarEventos();
}

async function cargarSelects() {
  // Nodos
  fetch(API_NODOS)
    .then(r => r.json())
    .then(data => {
      const nodoCreate = document.getElementById('nodo');
      const nodoFiltro = document.getElementById('filtroNodo');

      nodoCreate.innerHTML = '<option value="">(Sin nodo)</option>';
      nodoFiltro.innerHTML = '<option value="">Todos los nodos</option>';

      data.forEach(n => {
        const o1 = document.createElement('option');
        o1.value = n.id_nodo;
        o1.textContent = `${n.id_nodo} - ${n.nombre}`;
        nodoCreate.appendChild(o1);

        const o2 = document.createElement('option');
        o2.value = n.id_nodo;
        o2.textContent = `${n.id_nodo} - ${n.nombre}`;
        nodoFiltro.appendChild(o2);
      });
    })
    .catch(err => console.error('Error cargando nodos:', err));

  // Equipos
  fetch(API_EQUIPOS)
    .then(r => r.json())
    .then(data => {
      const equipoCreate = document.getElementById('equipo');
      const equipoFiltro = document.getElementById('filtroEquipo');

      equipoCreate.innerHTML = '<option value="">(Sin equipo)</option>';
      equipoFiltro.innerHTML = '<option value="">Todos los equipos</option>';

      data.forEach(e => {
        const label = `${e.id_equipo} - ${e.hostname}`;

        const o1 = document.createElement('option');
        o1.value = e.id_equipo;
        o1.textContent = label;
        equipoCreate.appendChild(o1);

        const o2 = document.createElement('option');
        o2.value = e.id_equipo;
        o2.textContent = label;
        equipoFiltro.appendChild(o2);
      });
    })
    .catch(err => console.error('Error cargando equipos:', err));
}

function buildQuery() {
  const params = new URLSearchParams();

  const nodo = document.getElementById('filtroNodo').value;
  const equipo = document.getElementById('filtroEquipo').value;
  const severidad = document.getElementById('filtroSeveridad').value;
  const desde = document.getElementById('desde').value;
  const hasta = document.getElementById('hasta').value;

  if (nodo) params.set('nodo', nodo);
  if (equipo) params.set('equipo', equipo);
  if (severidad) params.set('severidad', severidad);
  if (desde) params.set('desde', `${desde} 00:00:00`);
  if (hasta) params.set('hasta', `${hasta} 23:59:59`);

  params.set('limit', '200');

  return params.toString();
}

function cargarEventos() {
  const q = buildQuery();
  fetch(`${API_EVENTOS}?${q}`)
    .then(r => r.json())
    .then(data => {
      const tbody = document.querySelector('#tablaEventos tbody');
      tbody.innerHTML = '';

      data.forEach(ev => {
        const tr = document.createElement('tr');
        tr.innerHTML = `
          <td>${ev.id_evento}</td>
          <td>${formatDate(ev.fecha)}</td>
          <td>${ev.nodo_nombre || '-'}</td>
          <td>${ev.equipo_hostname || '-'}</td>
          <td>${ev.tipo_evento}</td>
          <td><span class="badge sev-${(ev.severidad || 'INFO').toLowerCase()}">${ev.severidad}</span></td>
          <td>${ev.origen}</td>
          <td>${ev.descripcion || ''}</td>
        `;
        tbody.appendChild(tr);
      });
    })
    .catch(err => console.error('Error cargando eventos:', err));
}

function crearEvento(e) {
  e.preventDefault();

  const payload = {
    id_nodo: document.getElementById('nodo').value || null,
    id_equipo: document.getElementById('equipo').value || null,
    tipo_evento: document.getElementById('tipo_evento').value,
    severidad: document.getElementById('severidad').value,
    descripcion: document.getElementById('descripcion').value || null,
    origen: 'MANUAL',
    generar_alerta: document.getElementById('generar_alerta').checked
  };

  fetch(API_EVENTOS, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(payload)
  })
    .then(r => r.json())
    .then(resp => {
      alert(resp.message || 'Evento creado');
      document.getElementById('formEvento').reset();
      cargarEventos();
    })
    .catch(err => {
      console.error('Error creando evento:', err);
      alert('Error creando evento (ver consola)');
    });
}

function formatDate(value) {
  if (!value) return '';
  // Si viene como string ISO, lo mostramos directo
  const d = new Date(value);
  if (Number.isNaN(d.getTime())) return value;
  return d.toLocaleString();
}
