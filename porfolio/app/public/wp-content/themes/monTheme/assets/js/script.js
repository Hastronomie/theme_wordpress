class Torch {
  #btnAccueil;
  #spotlightCircle;
  #hiddenMessage;
  #body;
  #intro;
  #isLampActive;

  constructor() {
    this.#btnAccueil = document.getElementById("btnAccueil");
    this.#body = document.body;
    this.#intro = document.querySelector(".presentation-text");
    this.#hiddenMessage = document.getElementById("hiddenMessage");
    this.#spotlightCircle = document.getElementById("spotlight-circle");
    this.#isLampActive = false;

    this.#initEvents();
  }

  #initEvents() {
    if (!this.#btnAccueil) {
      console.error("Pas de torche détéctée");
      return;
    }

    this.#btnAccueil.addEventListener("click", () => {
      this.#isLampActive = !this.#isLampActive;
      this.#body.classList.toggle("lamp-on");
      this.#intro.classList.toggle("container-column");
      this.#hiddenMessage.classList.toggle("none");

      console.log("Lampe active : ", this.#isLampActive);
    });

    document.addEventListener("mousemove", (e) => {
      if (!this.#isLampActive || !this.#spotlightCircle) return;

      const x = e.clientX; // Utiliser clientX pour overlay (fixed)
      const y = e.clientY;

      this.#spotlightCircle.setAttribute("cx", x);
      this.#spotlightCircle.setAttribute("cy", y);
    });
  }
}

class BurgerMenu {
  #burgerBtn;
  #closeBtn;
  #navMenu;
  #overlay;

  constructor() {
    this.#burgerBtn = document.querySelector(".burger");
    this.#closeBtn = document.querySelector(".close");
    this.#navMenu = document.querySelector(".bandeau");
    this.#overlay = document.querySelector(".overlay-menu-mobile");

    this.#initEvents();
  }

  #initEvents() {
    if (!this.#burgerBtn || !this.#navMenu) return;

    // Fonction de bascule unique
    const toggleMenu = () => {
      this.#navMenu.classList.toggle("open");
      this.#overlay.classList.toggle("open");
    };

    // Écouteurs multiples ciblant la même fonction
    this.#burgerBtn.addEventListener("click", toggleMenu);
    this.#closeBtn.addEventListener("click", toggleMenu);
    this.#overlay.addEventListener("click", toggleMenu); // Clic dans le vide ferme le menu
  }
}

// Instanciation groupée
document.addEventListener("DOMContentLoaded", () => {
  new Torch();
  new BurgerMenu();
});
