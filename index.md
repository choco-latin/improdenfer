---
layout: default
---

<section class="hero">

    <img class="hero-logo" src="{{ '/assets/images/logo.png' | relative_url }}" alt="">

    <h1>Impro d'Enfer</h1>
    <p class="lead">Troupe d'improvisation Parisienne</p>

    <a class="btn" href="{{ '/spectacles/' | relative_url }}">Prochains évenements</a>


    <h2>Suis nous sur Instagram !</h2>

    <a class="btn" href="{{ site.data.site.instagram }}">S'abonner à Impro d'Enfer sur Insta</a>

    {% include instagram.html %}

</section>


<section class="dark center">

    <img class="mini-logo" src="{{ '/assets/images/logo.png' | relative_url }}" alt="">

    <h2>Reste à jour</h2>
    <p>Abonne-toi à notre newsletter et suis nos actualités et événements.</p>

    {% include framaform.html url=site.data.site.newsletter title="Newsletter" %}

</section>
