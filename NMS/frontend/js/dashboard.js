const API_DASH = 'http://localhost:3000/api/dashboard/summary';
const API_ALERTAS = 'http://localhost:3000/api/alertas';

document.addEventListener('DOMContentLoaded', () => {
  cargarKPIs();
  cargarNotificaciones();
});

function cargarKPIs() {
  fetch(API_DASH)
    .then(r => r.json())
    .then(d => {
      document.getElementById('kpiNodos').textContent = d.total_nodos;
      document.getElementById('kpiEquipos').textContent = d.total_equipos;
      document.getElementById('kpiOpen').textContent = d.alertas_open;
      document.getElementById('kpiCritical').textContent = d.alertas_critical;
    })
    .catch(err => console.error('Error cargando KPIs:', err));
}

function cargarNotificaciones() {
  const params = new URLSearchParams();
  params.set('estado', 'OPEN');
  params.set('limit', '8');

  fetch(`${API_ALERTAS}?${params.toString()}`)
    .then(r => r.json())
    .then(data => {
      const tbody = document.querySelector('#tablaHomeAlertas tbody');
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
        `;

        // Click -> ir a alertas con filtro OPEN
        tr.style.cursor = 'pointer';
        tr.addEventListener('click', () => {
          window.location.href = 'alertas.html';
        });

        tbody.appendChild(tr);
      });
    })
    .catch(err => console.error('Error cargando notificaciones:', err));
}

function formatDate(value) {
  if (!value) return '';
  const d = new Date(value);
  if (Number.isNaN(d.getTime())) return value;
  return d.toLocaleString();
}
