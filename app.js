// app.js
// Script de demostración para la práctica L4.2 (Arquitectura DevSecOps).
// Contiene fallos de seguridad INTENCIONALES para que las herramientas de
// SAST (CodeQL) y SCA (Dependabot) tengan algo real que detectar y reportar.

// --- Fallo 1: credencial hardcodeada en el código fuente ---
// CodeQL debe marcar esto como "hardcoded credentials".
const DB_PASSWORD = "SuperSecreta123!";

function connectToDatabase() {
  // Fix: ya no se loguea la contraseña en texto plano (hallazgo de CodeQL).
  console.log("Conectando a la base de datos...");
}

// --- Fallo 2: inyección de código vía eval() ---
// CodeQL debe marcar esto como "code injection" / uso inseguro de eval.
function calcularDesdeEntradaUsuario(expresionUsuario) {
  return eval(expresionUsuario);
}

function init() {
  connectToDatabase();
  console.log(calcularDesdeEntradaUsuario("2 + 2"));
}

init();
