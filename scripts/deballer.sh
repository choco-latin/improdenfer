#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# « Déballage » : prend le fichier .zip déposé à la racine du dépôt, copie son
# contenu dans le site, supprime le zip, puis prépare un commit.
# (Le push est fait ensuite par GitHub Actions ou GitLab CI, qui diffèrent.)
#
# Le zip peut contenir un dossier unique au sommet, ou directement le site.
# Si le zip contient un fichier _supprimer.txt (un chemin par ligne), les
# fichiers listés sont supprimés du dépôt, puis _supprimer.txt est effacé.
#
# Les fichiers du dossier .github ne sont jamais copiés : GitHub l'interdit.
# ---------------------------------------------------------------------------
set -e

zip=$(ls *.zip 2>/dev/null | head -1)
if [ -z "$zip" ]; then
    echo "Aucun zip à déballer."
    exit 0
fi
echo "Déballage de $zip"

rm -rf /tmp/x
unzip -q -o "$zip" -x "*/.github/*" ".github/*" -d /tmp/x || true

if [ "$(ls -A /tmp/x | wc -l)" = "1" ] && [ -d "$(ls -d /tmp/x/* | head -1)" ]; then
    src=$(ls -d /tmp/x/* | head -1)
else
    src=/tmp/x
fi
cp -r "$src"/. .

if [ -f _supprimer.txt ]; then
    grep -v '^#' _supprimer.txt | while IFS= read -r f; do
        case "$f" in ""|/*|*..*|.git*|*.zip) continue ;; esac
        git rm -rq --ignore-unmatch -- "$f"
        rm -rf -- "./$f"
    done
    git rm -q --ignore-unmatch _supprimer.txt
    rm -f _supprimer.txt
fi

git rm -q --ignore-unmatch "$zip"
rm -f "$zip"

git config user.name "Déballage automatique"
git config user.email "deballage@users.noreply.invalid"
git add -A
git commit -m "Déballage du site" || echo "Rien à valider."
