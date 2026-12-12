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


// Formulaire de contact : envoi en arrière-plan, sans quitter la page.
// Après l'envoi, le formulaire est vidé et un message s'affiche en dessous.
// (Sans JavaScript, le formulaire fonctionne quand même, via la page de Web3Forms.)

const form = document.querySelector('.contact form');

if (form) {
    const button = form.querySelector('button');
    const status = form.querySelector('.form-status');

    form.addEventListener('submit', async (event) => {
        event.preventDefault();

        button.disabled = true;
        status.textContent = '';
        status.className = 'form-status full';

        try {
            const response = await fetch(form.action, {
                method: 'POST',
                headers: { Accept: 'application/json' },
                body: new FormData(form),
            });
            const result = await response.json();

            if (!response.ok || !result.success) {
                throw new Error(result.message);
            }

            form.reset();
            status.textContent = form.dataset.succes;
            status.classList.add('ok');
        } catch (error) {
            status.textContent = form.dataset.erreur;
            status.classList.add('error');
        } finally {
            button.disabled = false;
        }
    });
}
