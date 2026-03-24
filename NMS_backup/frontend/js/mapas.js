const API_URL = "http://localhost:3000/api/mapas";

document.addEventListener("DOMContentLoaded", () => {
    cargarMapas();

    const form = document.getElementById("formMapa");

    form.addEventListener("submit", (e) => {
        e.preventDefault();

        const nuevoMapa = {
            id_empresa: 1,
            nombre: document.getElementById("nombreMapa").value,
            descripcion: document.getElementById("descripcionMapa").value
        };

        fetch(API_URL, {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify(nuevoMapa)
        })
        .then(response => response.json())
        .then(() => {
            form.reset();
            cargarMapas();
        })
        .catch(error => console.error("Error creando mapa:", error));
    });
});

function cargarMapas() {
    fetch(API_URL)
        .then(response => response.json())
        .then(data => {
            const tabla = document.querySelector("#tablaMapas tbody");
            tabla.innerHTML = "";

            data.forEach(mapa => {
                const fila = document.createElement("tr");

                fila.innerHTML = `
                    <td>${mapa.id_mapa}</td>
                    <td>${mapa.nombre}</td>
                    <td>${mapa.descripcion || ''}</td>
                    <td>${mapa.empresa}</td>
                `;

                tabla.appendChild(fila);
            });
        });
}