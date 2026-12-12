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

Le dépôt fonctionne à l'identique sur **GitHub** et sur **GitLab / Framagit**. Les deux
fichiers de configuration (`.github/workflows/` et `.gitlab-ci.yml`) appellent les mêmes
scripts du dossier `scripts/` :

- `scripts/instagram.sh` récupère les publications Instagram avant la construction ;
- `scripts/deballer.sh` déballe le `.zip` déposé à la racine du dépôt.

### GitHub

1. Créer un dépôt public, Settings → Pages → source « GitHub Actions ».
2. Coller à la main dans `.github/workflows/` les fichiers `pages.yml` et `unpack.yml`
   (un zip ne peut pas modifier ce dossier).

Sur un dépôt sans modification pendant 60 jours, GitHub suspend la reconstruction
nocturne : la réactiver dans l'onglet Actions.

### GitLab (Framagit)

1. Créer un projet sur framagit.org et y déposer les fichiers (dont `.gitlab-ci.yml`,
   que le zip contient bien, contrairement à `.github`).
2. Vérifier dans Settings → CI/CD → Runners qu'un runner partagé est activé.
3. Reconstruction nocturne : Build → Pipeline schedules → New schedule (tous les jours,
   branche principale).
4. Déballage automatique des zips (facultatif) : créer un jeton dans Settings → Access
   tokens (rôle Maintainer, droit `write_repository`), puis le copier dans
   Settings → CI/CD → Variables sous le nom `DEBALLAGE_TOKEN` (cocher « Mask variable »).
   Sans ce jeton, les fichiers se déposent à la main.
5. Le site apparaît à l'adresse indiquée dans Deploy → Pages.

### Nom de domaine

Dans les réglages Pages, ajouter `improdenfer.com` et `www.improdenfer.com`, puis créer
les enregistrements DNS indiqués par la plateforme. Mettre aussi à jour
`_data/hebergeur.yml` (rubrique « Hébergement » des mentions légales) si l'hébergeur change.


## Tester en local (facultatif)

    bundle install
    bundle exec jekyll serve


## Événements, lieux et tarifs

- **`_data/spectacles.yml`** : un bloc par événement. Champs : `date`, `type`, `horaires`, `description`, `image`, `lieu` (clé de `lieux.yml`), `reservation` (lien Framaforms, laisser vide tant que les réservations ne sont pas ouvertes). Optionnels : `tarif` (remplace le prix par défaut, `0` = « Gratuit ») et `reservation_texte` (remplace le message sous « Réservation »).
- **`_data/lieux.yml`** : chaque lieu est écrit une seule fois (nom, adresse, accès). La carte Google Maps de la page événement est générée à partir de l'adresse.
- **`_data/reservation.yml`** : prix par défaut selon le type d'événement (Atelier Découverte 10, Cabaret 6, Match 6) et phrases de paiement / confirmation.
- Chaque événement a automatiquement sa page : `/spectacles/AAAA-MM-JJ-type/` (générée par `_plugins/evenements.rb`, modèle dans `_layouts/evenement.html`).
- `404.html` : page « Page introuvable » avec un lien vers les spectacles.


## Fichiers de compatibilité avec l'ancien site

`about-3.html` redirige l'ancienne adresse Wix vers `/nous-rejoindre/`. Il commence par un commentaire expliquant qu'on pourra le supprimer un jour.
