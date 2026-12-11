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
{% assign mois  = "janvier,février,mars,avril,mai,juin,juillet,août,septembre,octobre,novembre,décembre" | split: "," %}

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

            {% assign idx = k | slice: 11, 3 | plus: 0 | minus: 1 %}
            {% assign e   = site.data.spectacles[idx] %}
            {% assign m   = e.date | date: "%-m" | minus: 1 %}

            <article class="event">

                <div class="event-info">

                    <p>{{ e.type }}</p>

                    <p class="event-date">
                        {{ e.date | date: "%d" }} {{ mois[m] | capitalize }} {{ e.date | date: "%Y" }}
                        <br>
                        <em>de {{ e.horaires }}</em>
                    </p>

                    <p>{{ e.description }}</p>

                    {% if e.reservation %}
                        <a class="btn" href="{{ e.reservation }}">Réserver</a>
                    {% endif %}

                </div>

                <img src="{{ '/assets/images/spectacles/' | append: e.image | relative_url }}"
                     alt="Affiche : {{ e.type }} du {{ e.date | date: '%d/%m/%Y' }}"
                     loading="lazy">

            </article>

        {% endif %}

    {% endfor %}

</section>
