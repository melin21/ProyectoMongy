// 1. Buscar los elementos de la página por su id
const formulario = document.getElementById("formLogin");
const inputCorreo = document.getElementById("correo");
const inputClave = document.getElementById("clave");
const iconoOjo = document.getElementById("verClave");
const mensaje = document.getElementById("mensaje");

// 2. Si ya hay una sesión activa, no tiene sentido mostrar el login
//    sessionStorage.getItem devuelve null si no existe esa clave
if (sessionStorage.getItem("sesion")) {
    window.location.href = "historia_mapa.html";
}

// 3. Función para mostrar una alerta de Bootstrap
//    tipo puede ser "danger" (rojo) o "success" (verde)
function mostrarMensaje(texto, tipo) {
    mensaje.textContent = texto;
    mensaje.classList.remove("d-none", "alert-danger", "alert-success");
    mensaje.classList.add("alert-" + tipo);
}

// 4. El ojito: muestra u oculta la contraseña
iconoOjo.addEventListener("click", function () {
    if (inputClave.type === "password") {
        inputClave.type = "text";
        iconoOjo.className = "bi bi-eye-slash";
    } else {
        inputClave.type = "password";
        iconoOjo.className = "bi bi-eye";
    }
});

// 5. Escuchar cuando se envía el formulario
formulario.addEventListener("submit", function (evento) {

    // Evita que la página se recargue
    evento.preventDefault();

    const correo = inputCorreo.value.trim().toLowerCase();
    const clave = inputClave.value;

    // 6. Validar que no haya campos vacíos
    if (correo === "" || clave === "") {
        mostrarMensaje("Completa el correo y la contraseña.", "danger");
        return;
    }

    // 7. Leer los usuarios guardados en el registro (localStorage)
    const usuarios = JSON.parse(localStorage.getItem("usuarios")) || [];

    // 8. Buscar un usuario cuyo correo Y contraseña coincidan
    //    .find devuelve el primero que cumpla, o undefined si ninguno cumple
    const usuarioEncontrado = usuarios.find(function (u) {
        return u.correo === correo && u.clave === clave;
    });

    // 9. Si no se encontró, mostrar error
    if (!usuarioEncontrado) {
        mostrarMensaje("Correo o contraseña incorrectos.", "danger");
        return;
    }

    // 10. Guardar la sesión en sessionStorage
    //     Se guardan solo los datos necesarios (nunca la contraseña)
    sessionStorage.setItem("sesion", JSON.stringify({
        usuario: usuarioEncontrado.usuario,
        correo: usuarioEncontrado.correo,
        fecha: usuarioEncontrado.fecha
    }));

    // 11. Avisar y mandar a la página principal
    mostrarMensaje("¡Bienvenido, " + usuarioEncontrado.usuario + "!", "success");

    setTimeout(function () {
        window.location.href = "historia_mapa.html";
    }, 1000);
});