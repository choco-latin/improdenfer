#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# Récupère les dernières publications Instagram (via le flux Behold indiqué
# dans _data/site.yml, ligne « instagram_feed ») et les enregistre dans
# _data/instagram_feed.json, que le carrousel de l'accueil lit pendant la
# construction du site.
#
# Utilisé à l'identique par GitHub Actions et par GitLab CI.
# Si le flux est indisponible, le site se construit quand même (carrousel vide).
# ---------------------------------------------------------------------------

url=$(sed -n 's/^instagram_feed: *//p' _data/site.yml | tr -d '"')
echo "Flux : $url"

if curl -fsSL "$url" -o /tmp/feed.json; then
    mv /tmp/feed.json _data/instagram_feed.json
    python3 -c "import json; print(len(json.load(open('_data/instagram_feed.json'))['posts']), 'publications récupérées')"
else
    echo "ATTENTION : flux Instagram indisponible, le carrousel sera vide"
fi
