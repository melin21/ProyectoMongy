// 1. Buscar los elementos de la página por su id
const formulario = document.getElementById("formRegistro");
const inputUsuario = document.getElementById("usuario");
const inputCorreo = document.getElementById("correo");
const inputClave = document.getElementById("clave");
const inputConfirmar = document.getElementById("confirmarClave");
const mensaje = document.getElementById("mensaje");
 
// 2. Función para mostrar una alerta de Bootstrap
//    tipo puede ser "danger" (rojo) o "success" (verde)
function mostrarMensaje(texto, tipo) {
    mensaje.textContent = texto;                                // escribe el texto
    mensaje.classList.remove("d-none", "alert-danger", "alert-success"); // limpia clases anteriores
    mensaje.classList.add("alert-" + tipo);                     // agrega el color correcto
}
 
// 3. Función para el ojito: muestra u oculta una contraseña
function activarOjo(idIcono, input) {
    const icono = document.getElementById(idIcono);
 
    icono.addEventListener("click", function () {
        if (input.type === "password") {
            input.type = "text";                   // muestra la contraseña
            icono.className = "bi bi-eye-slash";   // ojo tachado
        } else {
            input.type = "password";               // la oculta
            icono.className = "bi bi-eye";         // ojo normal
        }
    });
}
 
activarOjo("verClave", inputClave);
activarOjo("verConfirmar", inputConfirmar);
 
// 4. Escuchar cuando se envía el formulario
formulario.addEventListener("submit", function (evento) {
 
    // Evita que la página se recargue (comportamiento normal del formulario)
    evento.preventDefault();
 
    // .trim() quita los espacios al inicio y al final
    const usuario = inputUsuario.value.trim();
    const correo = inputCorreo.value.trim().toLowerCase();
    const clave = inputClave.value;
    const confirmar = inputConfirmar.value;
 
    // 5. Validaciones (si algo falla, mostramos el error y salimos con return)
    if (usuario === "" || correo === "" || clave === "" || confirmar === "") {
        mostrarMensaje("Completa todos los campos.", "danger");
        return;
    }
 
    if (usuario.length < 3) {
        mostrarMensaje("El nombre de usuario debe tener al menos 3 caracteres.", "danger");
        return;
    }
 
    if (clave.length < 6) {
        mostrarMensaje("La contraseña debe tener al menos 6 caracteres.", "danger");
        return;
    }
 
    if (clave !== confirmar) {
        mostrarMensaje("Las contraseñas no coinciden.", "danger");
        return;
    }
 
    // 6. Leer los usuarios ya guardados en localStorage
    //    Si no hay ninguno todavía, usamos una lista vacía []
    const usuarios = JSON.parse(localStorage.getItem("usuarios")) || [];
 
    // 7. Revisar que el correo no esté registrado
    const yaExiste = usuarios.some(function (u) {
        return u.correo === correo;
    });
 
    if (yaExiste) {
        mostrarMensaje("Ese correo ya está registrado.", "danger");
        return;
    }
 
    // 8. Crear el objeto del nuevo usuario
    const nuevoUsuario = {
        usuario: usuario,
        correo: correo,
        clave: clave,
        fecha: new Date().toLocaleDateString("es-CO", { month: "long", year: "numeric" })
    };
 
    // 9. Agregarlo a la lista y guardar todo en localStorage
    //    localStorage solo guarda texto, por eso usamos JSON.stringify
    usuarios.push(nuevoUsuario);
    localStorage.setItem("usuarios", JSON.stringify(usuarios));
 
    // 10. Avisar que todo salió bien y mandar al login
    mostrarMensaje("¡Cuenta creada! Redirigiendo al inicio de sesión...", "success");
    formulario.reset();
 
    setTimeout(function () {
        window.location.href = "login.html";
    }, 1500); // espera 1.5 segundos para que se alcance a leer el mensaje
});