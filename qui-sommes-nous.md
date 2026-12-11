---
layout: default
title: Qui sommes-nous ?
permalink: /qui-sommes-nous/
description: Envie d'en savoir plus sur les démons de la troupe ? Viens en apprendre plus sur cette joyeuse bande que sont les Impro d'Enfer !
---

<section class="hero hero-short">
    <h1>Mais qui diable sont les Impro d'enfer ?</h1>
    <p class="lead">Aka vos démons préférés</p>
</section>


<section class="dark story">

    <p>
        Créée en 2015 par Violaine et Isabelle qui jouaient ensemble depuis quelques années
        dans le 14e (Impro Sans Nier, Paris Anim' et son Festival Impro 14), Impro D'Enfer est
        une troupe d'improvisation parisienne très ancrée dans le 14e arrondissement (où elle a
        été accueillie successivement en résidence à Paris Anim', à la MPAA, puis s'est installée
        à Florimont Espace Maindron et à l'Annexe 14). Depuis ses débuts, elle s'adresse aux
        pratiquant.e.s confirmé.e.s en impro et propose des matchs classiques bimestriels à
        domicile avec patinoire, arbitre, musique et bien sûr, chaussettes !
    </p>

    <div class="photo-row">
        <img src="{{ '/assets/images/qui-sommes-nous/1.jpg' | relative_url }}" alt="Forum des assos du 14e en 2015" loading="lazy">
        <img src="{{ '/assets/images/qui-sommes-nous/2.jpg' | relative_url }}" alt="Match contre les Malades de L'Imaginaire" loading="lazy">
        <img src="{{ '/assets/images/qui-sommes-nous/3.jpg' | relative_url }}" alt="Cabaret au Kibélé en 2017" loading="lazy">
    </div>

</section>


<section class="dark story alt">

    <h2>Et ils font quoi au fait ?</h2>
    <p class="lead">Aaah mais on t'a pas diiit ???</p>

    <p>
        Impro D'Enfer répond présent à de nombreux événements associatifs dans le 14e
        arrondissement de Paris (forum des associations, animations pour différents publics,
        spectacles au Moulin à Café) et organise des ateliers découverte de l'impro depuis ses
        débuts - via la Carte citoyenne ou via des sessions découvertes. Devant le grand nombre
        de demandes pour apprendre les fondamentaux de l'impro ou pour s'entraîner à la pratique
        des cabarets et des matchs, Impro D'Enfer proposera pour la saison 2025-2026 : un atelier
        "débutants" le jeudi soir, des ateliers "intermédiaires" et "intermérdiaires-avancés"
        le mardi soir. Le mercredi soir, c'est l'entraînement des improvisateurs confirmés.
        Et enfin, des stages sont régulièrement organisés. Stay tuned!
    </p>

    <div class="photo-row">
        <img src="{{ '/assets/images/qui-sommes-nous/4.jpg' | relative_url }}" alt="Match au Moulin à Café en 2022" loading="lazy">
        <img src="{{ '/assets/images/qui-sommes-nous/5.jpg' | relative_url }}" alt="Cabaret à l'Improvibar en 2022" loading="lazy">
        <img src="{{ '/assets/images/qui-sommes-nous/6.jpg' | relative_url }}" alt="Match contre La Cible en 2023" loading="lazy">
    </div>

</section>


<section class="dark story">

    <h2>Une tournée dans toute la France</h2>
    <p class="lead">Et même à l'international !</p>

    <p>
        Depuis sa création, Impro d'Enfer parcourt Paris, mais pas que ! En France comme
        Outre-Manche, Impro D'Enfer se déplace aux quatre coins du globe pour divertir des
        publics toujours plus chauds.
    </p>

    <div class="photo-row">
        <img src="{{ '/assets/images/qui-sommes-nous/7.jpg' | relative_url }}" alt="Match à Londres au Young Actors Theatre" loading="lazy">
        <img src="{{ '/assets/images/qui-sommes-nous/8.jpg' | relative_url }}" alt="Le groupe du Mardi devant l'Improvibar après un match" loading="lazy">
        <img src="{{ '/assets/images/qui-sommes-nous/9.jpg' | relative_url }}" alt="Match contre la LIBAP en 2022" loading="lazy">
    </div>

</section>


<section class="dark team">

    <h2>La team démoniaque</h2>

    <div class="team-grid">

        {% for m in site.data.equipe %}
        <figure class="member">
            <img src="{{ '/assets/images/equipe/' | append: m.photo | relative_url }}" alt="{{ m.nom }}" loading="lazy">
            <figcaption>
                <h3>{{ m.nom }}</h3>
                <p>{{ m.texte }}</p>
            </figcaption>
        </figure>
        {% endfor %}

        <figure class="member">
            <img class="logo-card" src="{{ '/assets/images/logo.png' | relative_url }}" alt="Logo Impro d'Enfer">
            <figcaption>
                <h3>Et beaucoup d'autres encore !!</h3>
                <p>
                    Pour des raisons de sécurité, tous les comédiens de la troupe ne souhaitent
                    pas dévoiler leur image, il ne faudrait pas créer une émeute sur la place de
                    la mairie du 14e !!
                </p>
            </figcaption>
        </figure>

    </div>

</section>
