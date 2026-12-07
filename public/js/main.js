/* ------- LOGIN PAGE HIDE/REVEAL LOGIC ------- */
const accountButton = document.querySelector(".account-button");

accountButton.addEventListener("click", () => {
    document.body.classList.toggle("is-welcome");

    /* --- Laggy/Load Animation Logic --- */
    setTimeout(() => {
        document.body.classList.add("is-loaded");
    }, 500);
});

if (!document.body.classList.contains("is-welcome")) {
    document.body.classList.remove("is-loaded");
}