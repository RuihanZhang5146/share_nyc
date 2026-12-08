---
title: What should I do if...?
summary: Find immediate next steps and the official resources for situations that can come up in NYC.
permalink: /scenarios/
nav_section: /guide/
searchable: true
tags: [situations, examples, action, help]
---
<p class="urgent-note">If you need police, fire, or medical assistance right away, <a href="tel:911">call 911</a>.</p>

{% for scenario in site.data.scenarios %}
<details id="{{ scenario.id }}" class="scenario-details">
  <summary>{{ scenario.title }}</summary>
  <div>
    <p>{{ scenario.action }}</p>
    <p><a class="text-link" href="{{ scenario.guide | relative_url }}">{{ scenario.link }} {% include icon.html name="arrow" %}</a></p>
  </div>
</details>
{% endfor %}

<p class="note">Sources checked December 7, 2026. Source links and service details are listed on the linked guidance pages.</p>

<p class="note">Human editorial review pending.</p>
