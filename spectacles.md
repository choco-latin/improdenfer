---
layout: default
title: Spectacles
permalink: /spectacles/
---
<section class="hero hero-short">
  <h1>Prochains spectacles</h1>
  <p class="lead">Venez voir les Impro d'Enfer se donner coeurs et âmes dans des matchs et cabarets endiablés !</p>
</section>

{% assign today = site.time | date: "%Y-%m-%d" %}
{% assign events = site.data.spectacles | sort: "date" %}
{% assign mois = "janvier,février,mars,avril,mai,juin,juillet,août,septembre,octobre,novembre,décembre" | split: "," %}
<section class="events">
{% for e in events %}{% assign d = e.date | date: "%Y-%m-%d" %}{% if d >= today %}
  {% assign m = e.date | date: "%-m" | minus: 1 %}
  <article class="event">
    <div class="event-info">
      <p>{{ e.type }}</p>
      <p class="event-date">{{ e.date | date: "%d" }} {{ mois[m] | capitalize }} {{ e.date | date: "%Y" }}<br><em>de {{ e.horaires }}</em></p>
      <p>{{ e.description }}</p>
      {% if e.reservation %}<a class="btn" href="{{ e.reservation }}">Réserver</a>{% endif %}
    </div>
    <img src="{{ '/assets/images/spectacles/' | append: e.image | relative_url }}" alt="{{ e.type }} du {{ e.date | date: '%d/%m' }}" loading="lazy">
  </article>
{% endif %}{% endfor %}
</section>
