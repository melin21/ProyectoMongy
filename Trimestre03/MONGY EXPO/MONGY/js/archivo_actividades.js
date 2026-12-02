// Leer la sesión guardada en sessionStorage al iniciar sesión
const sesion = sessionStorage.getItem("sesion");

// Si no existe (null), el usuario no ha iniciado sesión: volver al login
if (!sesion) {
    window.location.href = "login.html";
}

// ---------- VENTANAS EMERGENTES ----------

// Botones que abren una ventana (los que tienen data-modal)
const botonesAbrir = document.querySelectorAll(".boton-practicar[data-modal]");

// Todas las ventanas y todos los botones de cerrar
const ventanas = document.querySelectorAll(".ventana-emergente");
const botonesCerrar = document.querySelectorAll(".cerrar-ventana");

// Abrir
botonesAbrir.forEach(function (boton) {
    boton.addEventListener("click", function () {
        const idModal = boton.dataset.modal;
        const modal = document.getElementById(idModal);
        modal.classList.add("activa");
    });
});

// Cerrar con la X
botonesCerrar.forEach(function (boton) {
    boton.addEventListener("click", function (evento) {
        evento.preventDefault();
        boton.closest(".ventana-emergente").classList.remove("activa");
    });
});

// Cerrar al hacer clic en el fondo oscuro (fuera del contenido)
ventanas.forEach(function (ventana) {
    ventana.addEventListener("click", function (evento) {
        if (evento.target === ventana) {
            ventana.classList.remove("activa");
        }
    });
});

// Cerrar con la tecla Escape
document.addEventListener("keydown", function (evento) {
    if (evento.key === "Escape") {
        ventanas.forEach(function (ventana) {
            ventana.classList.remove("activa");
        });
    }
});

// ---------- AUDIOS DE VOCABULARIO ----------

const tarjetasVocabulario = document.querySelectorAll(".tarjeta-vocabulario");

// Variable para recordar qué audio está sonando
let audioActual = null;

tarjetasVocabulario.forEach(function (tarjeta) {
    tarjeta.addEventListener("click", function () {
        const rutaAudio = tarjeta.dataset.audio;

        // Si ya hay un audio sonando, detenerlo antes de reproducir otro
        if (audioActual) {
            audioActual.pause();
            audioActual.currentTime = 0;
        }

        // Crear y reproducir el nuevo audio
        audioActual = new Audio(rutaAudio);
        audioActual.play();
    });
});