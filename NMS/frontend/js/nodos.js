const API_NODOS = "http://localhost:3000/api/nodos";
const API_CIUDADES = "http://localhost:3000/api/ciudades";
const API_MAPAS = "http://localhost:3000/api/mapas";

document.addEventListener("DOMContentLoaded", () => {
    cargarNodos();
    cargarCiudades();
    cargarMapas();

    const form = document.getElementById("formNodo");

    form.addEventListener("submit", (e) => {
        e.preventDefault();

        const nuevoNodo = {
            id_empresa: 1,
            id_ciudad: document.getElementById("ciudad").value,
            id_mapa: document.getElementById("mapa").value,
            nombre: document.getElementById("nombre").value,
            ip_gestion: document.getElementById("ip_gestion").value,
            ubicacion: document.getElementById("ubicacion").value
        };

        fetch(API_NODOS, {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify(nuevoNodo)
        })
        .then(response => response.json())
        .then(() => {
            form.reset();
            cargarNodos();
        })
        .catch(error => {
            console.error("Error creando nodo:", error);
        });
    });
});


// =========================
// CARGAR NODOS
// =========================
function cargarNodos() {
    fetch(API_NODOS)
        .then(response => response.json())
        .then(data => {
            const tabla = document.querySelector("#tablaNodos tbody");
            tabla.innerHTML = "";

            data.forEach(nodo => {
                const fila = document.createElement("tr");

                fila.innerHTML = `
                    <td>${nodo.id_nodo}</td>
                    <td>${nodo.nombre}</td>
                    <td>${nodo.ciudad}</td>
                    <td>${nodo.mapa}</td>
                `;

                tabla.appendChild(fila);
            });
        })
        .catch(error => {
            console.error("Error cargando nodos:", error);
        });
}


// =========================
// CARGAR CIUDADES DINÁMICAMENTE
// =========================
function cargarCiudades() {
    fetch(API_CIUDADES)
        .then(response => response.json())
        .then(data => {
            const select = document.getElementById("ciudad");
            select.innerHTML = "";

            data.forEach(ciudad => {
                const option = document.createElement("option");
                option.value = ciudad.id_ciudad;
                option.textContent = ciudad.nombre;
                select.appendChild(option);
            });
        })
        .catch(error => {
            console.error("Error cargando ciudades:", error);
        });
}


// =========================
// CARGAR MAPAS DINÁMICAMENTE
// =========================
function cargarMapas() {
    fetch(API_MAPAS)
        .then(response => response.json())
        .then(data => {
            const select = document.getElementById("mapa");
            select.innerHTML = "";

            data.forEach(mapa => {
                const option = document.createElement("option");
                option.value = mapa.id_mapa;
                option.textContent = mapa.nombre;
                select.appendChild(option);
            });
        })
        .catch(error => {
            console.error("Error cargando mapas:", error);
        });
}