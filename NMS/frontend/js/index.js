// ================= NOTIFICACIONES =================
function toggleNotificaciones() {
    const box = document.getElementById("notifBox");
    box.style.display = box.style.display === "none" ? "block" : "none";
}

function cargarNotificaciones() {

    fetch("http://localhost:3000/api/eventos")
        .then(res => res.json())
        .then(data => {

            // 🔔 contador
            document.getElementById("notifCount").textContent = data.length;

            const lista = document.getElementById("listaEventos");
            lista.innerHTML = "";

            data.slice(-5).reverse().forEach(ev => {

                const li = document.createElement("li");

                li.textContent = ev.descripcion;
                li.style.padding = "5px";

                // 🎨 colores por estado
                if (ev.descripcion?.includes("DOWN")) {
                    li.style.color = "red";
                } else if (ev.descripcion?.includes("UP")) {
                    li.style.color = "green";
                }

                lista.appendChild(li);
            });

        })
        .catch(err => console.error("Error cargando eventos:", err));
}

// refresco automático
setInterval(cargarNotificaciones, 3000);
cargarNotificaciones();


// ================= MAPA LEAFLET =================
function iniciarMapa() {

    const mapContainer = document.getElementById("map");

    // ⚠️ evitar error si no existe el div
    if (!mapContainer) return;

    const map = L.map('map').setView([15.5, -88.0], 8); // Honduras

    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: '© OpenStreetMap'
    }).addTo(map);

    // 🔥 marcador ejemplo
    L.marker([15.5, -88.0])
        .addTo(map)
        .bindPopup("Nodo Central")
        .openPopup();
}

// iniciar cuando cargue todo
document.addEventListener("DOMContentLoaded", () => {
    iniciarMapa();
});