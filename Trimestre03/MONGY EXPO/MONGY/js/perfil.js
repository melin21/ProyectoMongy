
// 1. Leer la sesión activa (la guardó login.js en sessionStorage)
const sesion = JSON.parse(sessionStorage.getItem("sesion"));
 
// 2. Protección de la página: sin sesión vuelve al login; con sesión muestra los datos
if (!sesion) {
    window.location.href = "login.html";
} else {
    document.getElementById("nombrePerfil").textContent = sesion.usuario;
    document.getElementById("correoPerfil").textContent = sesion.correo;
    document.getElementById("fechaPerfil").textContent = sesion.fecha;
}
 
// AJUSTES (interruptores) guardados en localStorage
 
const interruptorSonido = document.getElementById("sonido");
const interruptorRecordatorio = document.getElementById("recordatorio");
 
// 3. Cada usuario tiene sus propios ajustes: usamos su correo en la clave
const claveAjustes = sesion ? "ajustes_" + sesion.correo : "ajustes";
 
// 4. Cargar los ajustes guardados (si existen)
const ajustesGuardados = JSON.parse(localStorage.getItem(claveAjustes));
 
if (ajustesGuardados) {
    interruptorSonido.checked = ajustesGuardados.sonido;
    interruptorRecordatorio.checked = ajustesGuardados.recordatorio;
}
 
// 5. Guardar el estado actual de los dos interruptores
function guardarAjustes() {
    const ajustes = {
        sonido: interruptorSonido.checked,
        recordatorio: interruptorRecordatorio.checked
    };
    localStorage.setItem(claveAjustes, JSON.stringify(ajustes));
}
 
// 6. Cada vez que el usuario cambia un interruptor, se guarda
interruptorSonido.addEventListener("change", guardarAjustes);
interruptorRecordatorio.addEventListener("change", guardarAjustes);
 
// CERRAR SESIÓN
 
// 7. El botón "Sí, cerrar" del modal de Bootstrap
document.getElementById("confirmarCerrar").addEventListener("click", function () {
    sessionStorage.removeItem("sesion");   // borra solo la sesión
    window.location.href = "login.html";
});