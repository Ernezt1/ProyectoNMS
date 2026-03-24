const API_URL = "http://localhost:3000/api/ciudades";

document.addEventListener("DOMContentLoaded", () => {
    cargarCiudades();

    const form = document.getElementById("formCiudad");

    form.addEventListener("submit", (e) => {
        e.preventDefault();

        const nuevaCiudad = {
            id_empresa: 1,
            nombre: document.getElementById("nombreCiudad").value
        };

        fetch(API_URL, {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify(nuevaCiudad)
        })
        .then(response => response.json())
        .then(() => {
            form.reset();
            cargarCiudades();
        })
        .catch(error => console.error("Error creando ciudad:", error));
    });
});

function cargarCiudades() {
    fetch(API_URL)
        .then(response => response.json())
        .then(data => {
            const tabla = document.querySelector("#tablaCiudades tbody");
            tabla.innerHTML = "";

            data.forEach(ciudad => {
                const fila = document.createElement("tr");

                fila.innerHTML = `
                    <td>${ciudad.id_ciudad}</td>
                    <td>${ciudad.nombre}</td>
                    <td>${ciudad.empresa}</td>
                `;

                tabla.appendChild(fila);
            });
        })
        .catch(error => console.error("Error cargando ciudades:", error));
}