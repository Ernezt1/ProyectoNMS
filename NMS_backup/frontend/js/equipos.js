const API_EQUIPOS = "http://localhost:3000/api/equipos";
const API_NODOS = "http://localhost:3000/api/nodos";
const API_MARCAS = "http://localhost:3000/api/marcas";
const API_TIPOS = "http://localhost:3000/api/tipos";

document.addEventListener("DOMContentLoaded", () => {
    cargarEquipos();
    cargarNodos();
    cargarMarcas();
    cargarTipos();

    const form = document.getElementById("formEquipo");

    form.addEventListener("submit", (e) => {
        e.preventDefault();

        const nuevoEquipo = {
            id_nodo: document.getElementById("nodo").value,
            hostname: document.getElementById("hostname").value,
            ip_gestion: document.getElementById("ip_gestion").value,
            id_marca: document.getElementById("marca").value,
            id_tipo: document.getElementById("tipo").value,
            estado_operativo: document.getElementById("estado").value
        };

        fetch(API_EQUIPOS, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(nuevoEquipo)
        })
        .then(res => res.json())
        .then(() => {
            form.reset();
            cargarEquipos();
        })
        .catch(err => console.error("Error creando equipo:", err));
    });
});

function cargarEquipos() {
    fetch(API_EQUIPOS)
        .then(res => res.json())
        .then(data => {
            const tabla = document.querySelector("#tablaEquipos tbody");
            tabla.innerHTML = "";

            data.forEach(eq => {
                const fila = document.createElement("tr");

                fila.innerHTML = `
                    <td>${eq.id_equipo}</td>
                    <td>${eq.hostname}</td>
                    <td>${eq.ip_gestion}</td>
                    <td>${eq.nodo}</td>
                    <td>${eq.marca}</td>
                    <td>${eq.tipo}</td>
                    <td>${eq.estado_operativo}</td>
                `;

                tabla.appendChild(fila);
            });
        });
}

function cargarNodos() {
    fetch(API_NODOS)
        .then(res => res.json())
        .then(data => {
            const select = document.getElementById("nodo");
            select.innerHTML = "";
            data.forEach(nodo => {
                const option = document.createElement("option");
                option.value = nodo.id_nodo;
                option.textContent = nodo.nombre;
                select.appendChild(option);
            });
        });
}

function cargarMarcas() {
    fetch(API_MARCAS)
        .then(res => res.json())
        .then(data => {
            const select = document.getElementById("marca");
            select.innerHTML = "";
            data.forEach(marca => {
                const option = document.createElement("option");
                option.value = marca.id_marca;
                option.textContent = marca.nombre;
                select.appendChild(option);
            });
        });
}

function cargarTipos() {
    fetch(API_TIPOS)
        .then(res => res.json())
        .then(data => {
            const select = document.getElementById("tipo");
            select.innerHTML = "";
            data.forEach(tipo => {
                const option = document.createElement("option");
                option.value = tipo.id_tipo;
                option.textContent = tipo.nombre;
                select.appendChild(option);
            });
        });
}