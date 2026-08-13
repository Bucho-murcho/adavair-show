// ==========================================
// ADAVAIR SHOW
// JAVASCRIPT
// ==========================================


// LOGIN FICTÍCIO
const EMAIL_CORRETO = "fa@adavair.com";
const SENHA_CORRETA = "adavair123";


// ==========================================
// LOGIN
// ==========================================

function login() {

    const emailInput = document.getElementById("email");
    const passwordInput = document.getElementById("password");
    const error = document.getElementById("error");

    const email = emailInput.value.trim();
    const password = passwordInput.value;

    // Limpa erro anterior
    error.textContent = "";

    // Verifica login
    if (email === EMAIL_CORRETO && password === SENHA_CORRETA) {

        const loginScreen = document.getElementById("loginScreen");
        const website = document.getElementById("website");

        loginScreen.style.display = "none";
        website.style.display = "block";

        window.scrollTo(0, 0);

    } else {

        error.textContent = "⚠ E-mail ou senha incorretos.";

    }
}


// ==========================================
// SAIR
// ==========================================

function logout() {

    const loginScreen = document.getElementById("loginScreen");
    const website = document.getElementById("website");

    website.style.display = "none";
    loginScreen.style.display = "flex";

    document.getElementById("email").value = "";
    document.getElementById("password").value = "";
    document.getElementById("error").textContent = "";

    window.scrollTo(0, 0);
}


// ==========================================
// BOTÃO DE NOVIDADES
// ==========================================

function showMessage() {

    const message = document.getElementById("message");

    message.textContent = "✦ Novidades incríveis estão chegando!";

    setTimeout(function () {

        message.textContent = "";

    }, 4000);
}


// ==========================================
// ENTER PARA FAZER LOGIN
// ==========================================

document.addEventListener("keydown", function (event) {

    if (event.key !== "Enter") {
        return;
    }

    const loginScreen = document.getElementById("loginScreen");

    if (loginScreen.style.display !== "none") {
        login();
    }

});