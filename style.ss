@import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@500;700;900&family=Poppins:wght@300;400;500;600;700;800&display=swap');


/* ================= GERAL ================= */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
}

body {
    background: #05030a;
    color: white;
    font-family: 'Poppins', sans-serif;
    overflow-x: hidden;
}


/* FUNDO */

body::before {
    content: "";

    position: fixed;

    width: 600px;
    height: 600px;

    top: -250px;
    left: -200px;

    background: #7800ff;

    filter: blur(180px);

    opacity: .25;

    z-index: -2;
}

body::after {
    content: "";

    position: fixed;

    width: 500px;
    height: 500px;

    right: -200px;
    bottom: -200px;

    background: #ff006e;

    filter: blur(180px);

    opacity: .2;

    z-index: -2;
}


/* ESTRELAS */

.stars {
    position: fixed;
    inset: 0;

    background-image:
        radial-gradient(#ffffff 1px, transparent 1px),
        radial-gradient(#ffffff66 1px, transparent 1px);

    background-size:
        90px 90px,
        150px 150px;

    background-position:
        0 0,
        40px 60px;

    opacity: .25;

    pointer-events: none;

    z-index: -1;

    animation: starsMove 20s linear infinite;
}

@keyframes starsMove {

    from {
        transform: translateY(0);
    }

    to {
        transform: translateY(100px);
    }
}


/* ================= LOGIN ================= */

.login-screen {

    min-height: 100vh;

    display: flex;

    align-items: center;
    justify-content: center;

    padding: 25px;
}

.login-card {

    width: 430px;
    max-width: 100%;

    padding: 45px;

    background: rgba(255,255,255,.06);

    border: 1px solid rgba(255,255,255,.12);

    border-radius: 30px;

    backdrop-filter: blur(25px);

    box-shadow:
        0 0 80px rgba(115,0,255,.2),
        inset 0 0 30px rgba(255,255,255,.02);

    text-align: center;

    animation: loginEntrance .8s ease;
}

@keyframes loginEntrance {

    from {
        opacity: 0;
        transform: translateY(30px) scale(.95);
    }

    to {
        opacity: 1;
        transform: translateY(0) scale(1);
    }
}


.logo {

    font-family: 'Orbitron', sans-serif;

    font-size: 38px;

    font-weight: 900;

    letter-spacing: 3px;

    background:
        linear-gradient(
            90deg,
            #00eaff,
            #8b00ff,
            #ff0077
        );

    -webkit-background-clip: text;

    color: transparent;
}

.logo span {
    color: #00eaff;
}

.login-subtitle {

    font-size: 11px;

    letter-spacing: 5px;

    color: #777;

    margin-top: 5px;
}

.login-icon {

    width: 65px;
    height: 65px;

    margin: 30px auto 20px;

    display: flex;

    align-items: center;
    justify-content: center;

    border-radius: 50%;

    font-size: 28px;

    background:
        linear-gradient(
            135deg,
            #7000ff,
            #ff0077
        );

    box-shadow:
        0 0 35px #8700ff77;

    animation: pulse 2s infinite;
}

@keyframes pulse {

    50% {
        box-shadow:
            0 0 55px #8700ffcc;
    }
}

.login-card h1 {

    font-size: 25px;

    margin-bottom: 8px;
}

.description {

    color: #888;

    font-size: 13px;

    line-height: 1.6;

    margin-bottom: 25px;
}


.input-box {

    text-align: left;

    margin-bottom: 18px;
}

.input-box label {

    display: block;

    color: #aaa;

    font-size: 13px;

    margin-bottom: 7px;
}

.input-box input {

    width: 100%;

    padding: 15px 16px;

    border-radius: 12px;

    border: 1px solid #ffffff18;

    background: #00000055;

    outline: none;

    color: white;

    font-size: 14px;

    transition: .3s;
}

.input-box input:focus {

    border-color: #9200ff;

    box-shadow:
        0 0 20px #9200ff33;
}


.login-button {

    width: 100%;

    padding: 16px;

    border: none;

    border-radius: 12px;

    background:
        linear-gradient(
            90deg,
            #7000ff,
            #e6007e
        );

    color: white;

    font-weight: 800;

    letter-spacing: 1px;

    cursor: pointer;

    transition: .3s;
}

.login-button:hover {

    transform: translateY(-3px);

    box-shadow:
        0 10px 35px #9500ff55;
}

.login-button span {
    margin-left: 8px;
}

.error {

    color: #ff4c91;

    font-size: 12px;

    min-height: 20px;

    margin-top: 12px;
}

.demo-login {

    margin-top: 20px;

    padding: 14px;

    border-radius: 12px;

    background: #ffffff06;

    color: #888;

    font-size: 11px;

    line-height: 1.8;
}

.demo-login small {

    color: #00eaff;

    letter-spacing: 2px;
}

.demo-login strong {
    color: #bbb;
}


/* ================= SITE ================= */

.website {
    display: none;
}


/* HEADER */

header {

    position: fixed;

    top: 0;
    left: 0;

    width: 100%;

    padding: 20px 7%;

    display: flex;

    align-items: center;

    justify-content: space-between;

    background: rgba(5,3,10,.75);

    backdrop-filter: blur(18px);

    border-bottom: 1px solid #ffffff0d;

    z-index: 100;
}

.header-logo {

    font-family: 'Orbitron';

    font-size: 18px;

    font-weight: 900;

    color: white;
}

.header-logo span {

    color: #9d00ff;

    margin-left: 5px;
}

nav {

    display: flex;

    gap: 35px;
}

nav a {

    color: #aaa;

    text-decoration: none;

    font-size: 13px;

    transition: .3s;
}

nav a:hover {
    color: #00eaff;
}

.logout {

    padding: 8px 17px;

    border: 1px solid #ff007755;

    border-radius: 30px;

    color: #ff4d91;

    background: transparent;

    cursor: pointer;

    transition: .3s;
}

.logout:hover {

    background: #ff007722;
}


/* ================= HERO ================= */

.hero {

    min-height: 100vh;

    padding: 150px 8% 80px;

    display: flex;

    align-items: center;

    justify-content: space-between;

    gap: 50px;

    position: relative;
}

.hero-content {

    max-width: 700px;

    z-index: 2;
}

.badge {

    display: inline-block;

    padding: 9px 16px;

    border: 1px solid #00eaff44;

    border-radius: 30px;

    color: #00eaff;

    background: #00eaff08;

    font-size: 11px;

    letter-spacing: 2px;

    margin-bottom: 25px;
}

.hero h1 {

    font-family: 'Orbitron';

    font-size: clamp(55px, 9vw, 110px);

    line-height: .9;

    letter-spacing: -5px;
}

.hero h1 span {

    display: block;

    background:
        linear-gradient(
            90deg,
            #00eaff,
            #8500ff,
            #ff0077
        );

    -webkit-background-clip: text;

    color: transparent;

    filter:
        drop-shadow(
            0 0 25px #7200ff55
        );
}

.hero p {

    max-width: 600px;

    color: #999;

    font-size: 17px;

    line-height: 1.8;

    margin: 30px 0;
}

.main-button {

    display: inline-flex;

    align-items: center;

    gap: 15px;

    padding: 15px 25px;

    color: white;

    text-decoration: none;

    border-radius: 30px;

    font-size: 13px;

    font-weight: 700;

    background:
        linear-gradient(
            90deg,
            #7200ff,
            #e8007f
        );

    box-shadow:
        0 0 35px #8400ff44;

    transition: .3s;
}

.main-button:hover {

    transform: translateY(-4px);

    box-shadow:
        0 10px 40px #8400ff66;
}


/* CÍRCULO */

.show-circle {

    width: 330px;
    height: 330px;

    border-radius: 50%;

    position: relative;

    display: flex;

    align-items: center;
    justify-content: center;

    background:
        radial-gradient(
            circle,
            #a500ff,
            #35006d 55%,
            #09000f 70%
        );

    box-shadow:
        0 0 60px #8500ff88,
        0 0 150px #ff007733;

    animation: floating 5s ease-in-out infinite;
}

@keyframes floating {

    0%,100% {
        transform: translateY(0) rotate(0);
    }

    50% {
        transform: translateY(-20px) rotate(5deg);
    }
}

.show-circle::before {

    content: "";

    position: absolute;

    inset: -20px;

    border-radius: 50%;

    border: 1px solid #00eaff66;

    animation: rotate 12s linear infinite;
}

@keyframes rotate {

    to {
        transform: rotate(360deg);
    }
}

.circle-text {

    position: absolute;

    font-size: 11px;

    letter-spacing: 4px;

    color: #ffffff99;
}

.star-big {

    font-size: 90px;

    color: white;

    text-shadow:
        0 0 30px #00eaff,
        0 0 60px #ff00aa;
}


/* ================= SECTIONS ================= */

.section {

    padding: 120px 8%;
}

.section-title span {

    color: #00eaff;

    font-family: 'Orbitron';

    font-size: 13px;
}

.section-title h2 {

    max-width: 700px;

    font-family: 'Orbitron';

    font-size: clamp(30px, 5vw, 55px);

    line-height: 1.1;

    margin: 15px 0 50px;
}

.section-title strong {

    color: #8d00ff;
}


/* CARDS */

.cards {

    display: grid;

    grid-template-columns:
        repeat(3, 1fr);

    gap: 22px;
}

.card {

    padding: 35px;

    min-height: 280px;

    border-radius: 22px;

    border: 1px solid #ffffff10;

    background:
        linear-gradient(
            145deg,
            #ffffff09,
            #ffffff03
        );

    position: relative;

    overflow: hidden;

    transition: .4s;
}

.card::before {

    content: "";

    position: absolute;

    width: 100px;
    height: 100px;

    right: -40px;
    top: -40px;

    background: #7800ff;

    filter: blur(60px);

    opacity: .3;
}

.card:hover {

    transform: translateY(-10px);

    border-color: #9000ff66;

    box-shadow:
        0 20px 50px #8000ff22;
}

.card-number {

    position: absolute;

    top: 25px;
    right: 25px;

    color: #ffffff22;

    font-family: 'Orbitron';

    font-size: 25px;
}

.card-icon {

    font-size: 45px;

    margin-bottom: 25px;
}

.card h3 {

    font-size: 22px;

    margin-bottom: 12px;
}

.card p {

    color: #888;

    font-size: 14px;

    line-height: 1.8;
}


/* ================= NOVIDADES ================= */

.news {

    margin: 30px 8% 120px;

    padding: 80px 50px;

    border-radius: 30px;

    text-align: center;

    background:
        linear-gradient(
            135deg,
            #4800a844,
            #ff007722
        );

    border: 1px solid #ffffff12;
}

.news-content {

    max-width: 700px;

    margin: auto;
}

.news span {

    color: #00eaff;

    font-size: 12px;

    letter-spacing: 4px;
}

.news h2 {

    font-family: 'Orbitron';

    font-size: clamp(35px, 6vw, 65px);

    margin: 20px 0;
}

.news p {

    color: #aaa;

    line-height: 1.7;
}

.news button {

    margin-top: 25px;

    padding: 14px 25px;

    border: none;

    border-radius: 30px;

    color: white;

    background:
        linear-gradient(
            90deg,
            #7200ff,
            #e50080
        );

    cursor: pointer;

    font-weight: 700;
}

.message {

    color: #00eaff !important;

    margin-top: 15px;
}


/* ================= FOOTER ================= */

footer {

    padding: 40px 8%;

    border-top: 1px solid #ffffff0d;

    display: flex;

    justify-content: space-between;

    color: #666;

    font-size: 12px;
}

footer div {

    font-family: 'Orbitron';

    color: #aaa;
}


/* ================= RESPONSIVO ================= */

@media (max-width: 850px) {

    nav {
        display: none;
    }

    .hero {

        text-align: center;

        justify-content: center;
    }

    .hero p {
        margin-left: auto;
        margin-right: auto;
    }

    .show-circle {

        position: absolute;

        opacity: .18;

        right: -100px;

        width: 300px;
        height: 300px;
    }

    .cards {

        grid-template-columns: 1fr;
    }

    footer {

        flex-direction: column;

        gap: 15px;

        text-align: center;
    }
}


@media (max-width: 500px) {

    .login-card {

        padding: 30px 22px;
    }

    .hero {

        padding-left: 6%;
        padding-right: 6%;
    }

    .hero h1 {

        font-size: 52px;

        letter-spacing: -3px;
    }

    .news {

        margin-left: 5%;
        margin-right: 5%;

        padding: 60px 25px;
    }
}