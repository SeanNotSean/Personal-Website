/* ------- LOGIN PAGE HIDE/REVEAL LOGIC ------- */
const accountButton = document.querySelector(".account-button");

/* --- Startup audio --- */
const startupSound = document.querySelector("#xp-startup");

/* --- Cursor Flickering Animation Logic --- */
let cursorTimer;

function flickerCursor() {
    const isBusy = document.body.classList.toggle("is-busy");

    const delay = isBusy
        ? 500 + Math.random() * 800
        : 20 + Math.random() * 100;

    cursorTimer = setTimeout(flickerCursor, delay);
}

accountButton.addEventListener("click", () => {
    document.body.classList.toggle("is-welcome");

    /* --- Cursor flickering starts + audio --- */
    if (document.body.classList.contains("is-welcome")) {
        startupSound.currentTime = 0;
        startupSound.play();
        startupSound.play().catch(() => {});
        
        flickerCursor();
    
        /* --- Laggy/Load Animation Logic --- */
        setTimeout(() => {
            document.body.classList.add("is-loaded");
        }, 500);
    }
    else {
        /* --- Send user back to initial login page (TESTING PHASE ONLY) ---*/
        startupSound.pause();
        startupSound.currentTime = 0;
        clearTimeout(cursorTimer);
        document.body.classList.remove("is-busy", "is-loaded");
    }
});