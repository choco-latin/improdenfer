---
layout: default
title: Spectacles
permalink: /spectacles/
---

<section class="hero hero-short">
    <h1>Prochains spectacles</h1>
    <p class="lead">
        Venez voir les Impro d'Enfer se donner coeurs et âmes
        dans des matchs et cabarets endiablés !
    </p>
</section>


{% comment %}
    Les événements viennent de _data/spectacles.yml.
    Ils sont triés par date (à date égale, l'ordre du fichier est conservé)
    et ceux déjà passés sont ignorés.
{% endcomment %}

{% assign today = site.time | date: "%Y-%m-%d" %}

{% comment %} Clé de tri : date + numéro d'ordre dans le fichier (garde l'ordre à date égale) {% endcomment %}
{% assign keys = "" | split: "" %}
{% for e in site.data.spectacles %}
    {% capture k %}{{ e.date | date: "%Y-%m-%d" }}-{{ forloop.index | prepend: "000" | slice: -3, 3 }}{% endcapture %}
    {% assign keys = keys | push: k %}
{% endfor %}
{% assign keys = keys | sort %}

<section class="events">

    {% for k in keys %}

        {% assign jour = k | slice: 0, 10 %}

        {% if jour >= today %}

            {% assign idx   = k | slice: 11, 3 | plus: 0 | minus: 1 %}
            {% assign e     = site.data.spectacles[idx] %}
            {% assign lieu  = site.data.lieux[e.lieu] %}

            <a class="event" href="{{ e.url | relative_url }}">

                <img src="{{ '/assets/images/spectacles/' | append: e.image | relative_url }}"
                     alt="Affiche : {{ e.type }} du {% include date-fr.html date=e.date annee=true %}"
                     loading="lazy">

                <div class="event-info">

                    <p class="event-type">{{ e.type }}</p>

                    <p class="event-date">
                        {% include date-fr.html date=e.date annee=true %}
                        <br>
                        <em>de {{ e.horaires }}</em>
                    </p>

                    {% if lieu %}
                        <p class="event-place">{{ lieu.nom }}</p>
                    {% endif %}

                    <p>{{ e.description }}</p>

                    <span class="btn">Voir et réserver</span>

                </div>

            </a>

        {% endif %}

    {% endfor %}

</section>
