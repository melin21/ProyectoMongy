// Leer la sesión guardada en sessionStorage al iniciar sesión
const sesion = sessionStorage.getItem("sesion");

if (!sesion) {
    window.location.href = "login.html";
}

const botonEstacion = document.getElementById("botonEstacion");
const cajaVideo = document.getElementById("cajaVideo");
const videoMongy = document.getElementById("videoMongy");
const cerrarVideo = document.getElementById("cerrarVideo");

// Al pulsar la estación: se muestra la caja y empieza el video
botonEstacion.addEventListener("click", function () {
    cajaVideo.classList.remove("d-none");
    videoMongy.play();
});

// Al pulsar la X: se detiene el video y se oculta la caja
cerrarVideo.addEventListener("click", function () {
    videoMongy.pause();
    videoMongy.currentTime = 0;
    cajaVideo.classList.add("d-none");
});