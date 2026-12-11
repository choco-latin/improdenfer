# Site Impro d'Enfer

Site statique Jekyll publié automatiquement sur GitLab Pages à chaque modification.

[https://choco-latin.github.io/improdenfer/](https://choco-latin.github.io/improdenfer/)

## Modifier le contenu

Tout ce qui change souvent est dans le dossier `_data/` :

- `spectacles.yml` : les événements. Ajoutez un bloc par événement et mettez l'affiche dans `assets/images/spectacles/`. Les événements passés disparaissent seuls.
- `instagram.yml` : les publications du carrousel (lien + description).
- `site.yml` : adresse, e-mail, réseaux, lien Framaforms de la newsletter, clé Web3Forms.

Les textes des pages sont dans les fichiers `.md` à la racine (Markdown).

## Images à ajouter (depuis le gestionnaire de médias Wix)

- `assets/images/logo.png` : logo
- `assets/images/hero.jpg` : photo de fond
- `assets/images/ateliers-confirmes.jpg` et `ateliers-fondamentaux.jpg` : visuels de « Nous rejoindre »
- `assets/images/spectacles/…` : affiches des événements

## Mise en ligne

1. Créer un projet sur gitlab.com et y pousser ces fichiers.
2. Remplacer les `A-REMPLACER` dans `_data/`.
3. Dans Build → Pipeline schedules, ajouter une exécution quotidienne pour masquer les événements passés.
4. Dans Deploy → Pages → Domains, ajouter `improdenfer.com` et `www.improdenfer.com`, puis créer les enregistrements DNS indiqués.

## Tester en local (facultatif)

    bundle install
    bundle exec jekyll serve

## Héberger sur GitHub plutôt que GitLab

Le fichier `.github/workflows/pages.yml` fait le même travail que `.gitlab-ci.yml`, reconstruction quotidienne comprise.

1. Créer un dépôt sur github.com et y déposer les fichiers (bouton « Add file → Upload files », dossiers compris).
2. Dans Settings → Pages, choisir « GitHub Actions » comme source.
3. Le site se publie à chaque modification ; l'onglet Actions montre l'avancement.

Attention : sur un dépôt public sans aucune modification pendant 60 jours, GitHub suspend la reconstruction quotidienne. Il suffit alors de la réactiver dans l'onglet Actions.
