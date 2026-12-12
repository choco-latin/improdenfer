# Site Impro d'Enfer

Site statique Jekyll publié automatiquement (GitHub Pages ou GitLab Pages) à chaque
modification, et reconstruit chaque nuit pour masquer les événements passés.


## Modifier le contenu

Tout ce qui change souvent est dans le dossier `_data/` :

- `spectacles.yml` : les événements. Ajoutez un bloc par événement et mettez l'affiche
  dans `assets/images/spectacles/`. Les événements passés disparaissent seuls.
- `equipe.yml` : la team démoniaque (nom, photo, texte). Photos dans `assets/images/equipe/`.
- `site.yml` : adresse, e-mail, réseaux, lien Framaforms de la newsletter, clé Web3Forms,
  lien du flux Behold.

Le carrousel Instagram se met à jour tout seul chaque nuit avec les 6 dernières
publications, via behold.so.

Les textes des pages sont dans les fichiers `.md` à la racine (Markdown) :
`nous-rejoindre.md`, `qui-sommes-nous.md`, `mentions-legales.md`,
`politique-de-confidentialite.md`.


## À compléter avant la mise en ligne

1. `_data/site.yml` : lien Framaforms de la newsletter, clé Web3Forms, lien Behold.
2. `_data/spectacles.yml` : le lien Framaforms de chaque événement (champ `reservation`).
3. `mentions-legales.md` : forme juridique, numéro d'enregistrement, directeur de la publication.


## Images

Toutes les images du site sont déjà dans `assets/images/` (logo, photo d'accueil,
photos de « Qui sommes-nous ? », portraits, affiches des spectacles).


## Mise en ligne

### GitHub (recommandé)

Le fichier `.github/workflows/pages.yml` construit et publie le site, reconstruction
nocturne comprise.

1. Créer un dépôt public sur github.com et y déposer les fichiers.
2. Dans Settings → Pages, choisir « GitHub Actions » comme source.
3. Le site se publie à chaque modification ; l'onglet Actions montre l'avancement.

Attention : sur un dépôt sans aucune modification pendant 60 jours, GitHub suspend la
reconstruction quotidienne. Il suffit de la réactiver dans l'onglet Actions.

### GitLab

Le fichier `.gitlab-ci.yml` fait la même chose. Ajouter une exécution quotidienne dans
Build → Pipeline schedules.

### Nom de domaine

Dans les réglages Pages, ajouter `improdenfer.com` et `www.improdenfer.com`, puis créer
les enregistrements DNS indiqués par la plateforme.


## Tester en local (facultatif)

    bundle install
    bundle exec jekyll serve


## Événements, lieux et tarifs

- **`_data/spectacles.yml`** : un bloc par événement. Champs : `date`, `type`, `horaires`, `description`, `image`, `lieu` (clé de `lieux.yml`), `reservation` (lien Framaforms, laisser vide tant que les réservations ne sont pas ouvertes). Optionnels : `tarif` (remplace le prix par défaut, `0` = « Gratuit ») et `reservation_texte` (remplace le message sous « Réservation »).
- **`_data/lieux.yml`** : chaque lieu est écrit une seule fois (nom, adresse, accès). La carte Google Maps de la page événement est générée à partir de l'adresse.
- **`_data/reservation.yml`** : prix par défaut selon le type d'événement (Atelier Découverte 10, Cabaret 6, Match 6) et phrases de paiement / confirmation.
- Chaque événement a automatiquement sa page : `/spectacles/AAAA-MM-JJ-type/` (générée par `_plugins/evenements.rb`, modèle dans `_layouts/evenement.html`).
- `404.html` : page « Page introuvable » avec un lien vers les spectacles.
