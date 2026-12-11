// Menu mobile : ouverture et fermeture avec le bouton burger

const burger = document.querySelector('.burger');

burger.addEventListener('click', () => {
    const open = document.body.classList.toggle('menu-open');
    burger.setAttribute('aria-expanded', open);
});


// Fermer le menu quand on clique sur un lien

document.querySelectorAll('.nav a').forEach((link) => {
    link.addEventListener('click', () => {
        document.body.classList.remove('menu-open');
    });
});
