---
title: Safety Guide
eyebrow: NYC-wide guidance
summary: Browse street safety, housing, transportation, health, and emergency guides.
permalink: /guide/
wide: true
searchable: true
tags: [safety, prevention, people, directions, topics]
---
<h2>Explore by topic</h2>
{% include topic-cards.html %}

<h2>Guides in development</h2>
<div class="directory-grid">
  {% for topic in site.data.topics %}
    {% if topic.planned %}
      <section id="{{ topic.id }}" class="directory-card">
        <h3>{{ topic.title }}</h3>
        <p>{{ topic.summary }} Full guide in development. Official resources are available now.</p>
        {% case topic.id %}
          {% when "reporting" %}{% assign related = "/resources/reporting/" %}
          {% when "digital-safety" %}{% assign related = "/resources/#digital-fraud" %}
          {% else %}{% assign related = "/resources/#" | append: topic.id %}
        {% endcase %}
        <a class="text-link" href="{{ related | relative_url }}">Find related resources {% include icon.html name="arrow" %}</a>
      </section>
    {% endif %}
  {% endfor %}
</div>
