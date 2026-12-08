---
title: Official Resources
eyebrow: NYC-wide directory
summary: Find official services for transportation, housing, healthcare, fraud, and weather alerts.
permalink: /resources/
nav_section: /resources/
searchable: true
tags: [sources, tenant, healthcare, financial scam, transit, alerts, FDNY, reports]
---
<p><a class="text-link" href="{{ '/resources/reporting/' | relative_url }}">Crime reporting and victim support {% include icon.html name="arrow" %}</a></p>
<p><a class="text-link" href="{{ '/universities/' | relative_url }}">University resource directory {% include icon.html name="arrow" %}</a></p>

{% for group in site.data.resources.groups %}
  <section id="{{ group.id }}">
    <h2>{{ group.title }}</h2>
    {% if group.id == 'digital-fraud' %}<p><a class="text-link" href="{{ '/guide/digital-safety/' | relative_url }}">Digital &amp; Financial Safety</a></p>{% endif %}
    {% if group.id == 'weather' %}<p><a class="text-link" href="{{ '/guide/weather/' | relative_url }}">Environmental &amp; Weather Safety</a></p>{% endif %}
    <ul class="article-list">
      {% for resource in group.links %}
        <li><h3><a href="{{ resource.url }}">{{ resource.title }}</a></h3><p>{{ resource.summary }}</p></li>
      {% endfor %}
    </ul>
  </section>
{% endfor %}
<p class="note">Sources checked on <time datetime="{{ site.data.resources.checked }}">{{ site.data.resources.checked | date: '%B %-d, %Y' }}</time>. Check linked providers for current hours and eligibility.</p>
