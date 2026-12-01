---
title: Tournaments and Players
permalink: /pages/player_list.html
description: AIGP tournament records, player ratings, and registered players.
---

<section class="site-section--tight">
  <div class="section-heading">
    <h1 class="section-title">Tournaments and Players</h1>
    <p class="section-summary">Find current AIGP tournaments and ratings on Leago, along with the association’s tournament and player records below.</p>
  </div>
  <p class="flex flex-wrap gap-2">
    <a class="button button-primary" href="{{ site.data.links.leago.events }}">Current Tournaments</a>
    <a class="button button-secondary" href="{{ site.data.links.leago.ratings }}">Player Ratings</a>
  </p>
</section>

<section class="site-section--tight">
  <h2 class="section-title">Tournament Records</h2>
  {% assign tournament_sheet = 'https://docs.google.com/spreadsheets/d/e/2PACX-1vQgmdKgn23nFJ3LurLpyd1Hq7y3CaYt2MlhlH1x9zl1oE5LwKT73lGR3p1GP9NzHbIGv8N5I_8YGEPq/pubhtml' %}
  {% assign tournament_embed = tournament_sheet | append: '?widget=true&headers=false' %}
  {% include responsive-iframe.html src=tournament_embed title="AIGP tournament records" ratio="spreadsheet-embed" fallback_url=tournament_sheet fallback_label="Open tournament records" %}
</section>

<section class="site-section--tight">
  <h2 class="section-title">Registered Players</h2>
  {% assign player_sheet = 'https://docs.google.com/spreadsheets/d/e/2PACX-1vT4_PV-w8OmTwNR-34r0bT3CB7HXB7UAwwrON-ogq95ce5loqxfQgM3tr3JtC4lO6IGp65p5PBxBNoD/pubhtml?gid=0&single=true' %}
  {% assign player_embed = player_sheet | append: '&widget=true&headers=false' %}
  {% include responsive-iframe.html src=player_embed title="AIGP registered players" ratio="spreadsheet-embed" fallback_url=player_sheet fallback_label="Open registered players list" %}
</section>
