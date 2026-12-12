# Crée automatiquement une page par événement listé dans _data/spectacles.yml.
#
# L'adresse de la page est de la forme /spectacles/2027-01-09-atelier-decouverte/
# Le contenu de la page vient du modèle _layouts/evenement.html.
# Rien à modifier ici pour ajouter un événement : il suffit de l'ajouter dans
# spectacles.yml.

module ImproDenfer
  class PageEvenement < Jekyll::Page
    def initialize(site, evenement, dossier)
      @site = site
      @base = site.source
      @dir  = dossier
      @name = "index.html"

      process(@name)
      read_yaml(File.join(@base, "_layouts"), "evenement.html")

      data["evenement"] = evenement
      data["title"]     = evenement["type"].to_s
    end
  end

  class GenerateurEvenements < Jekyll::Generator
    safe true

    def generate(site)
      evenements = site.data["spectacles"] || []

      evenements.each do |evenement|
        jour = evenement["date"].to_s[0, 10]
        type = Jekyll::Utils.slugify(evenement["type"].to_s, mode: "latin")
        dossier = "spectacles/#{jour}-#{type}"

        # Adresse de la page, réutilisée par la liste des spectacles
        evenement["url"] = "/#{dossier}/"

        site.pages << PageEvenement.new(site, evenement, dossier)
      end
    end
  end
end
