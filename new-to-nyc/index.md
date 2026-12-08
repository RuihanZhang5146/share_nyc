---
title: New to NYC
eyebrow: Getting started
summary: A practical checklist for your first week in New York City.
permalink: /new-to-nyc/
searchable: true
tags: [new student, first arrival, checklist, international, insurance, orientation]
---
## Your first-week checklist

<p data-checklist-storage>Progress is saved in this browser when local storage is available.</p>
<div class="checklist-status">
  <progress data-checklist-progress aria-label="Onboarding checklist progress" value="0" max="{{ site.data.checklist.size }}"></progress>
  <span data-checklist-count aria-live="polite">0 of {{ site.data.checklist.size }} completed</span>
  <button class="checklist-reset" type="button" data-checklist-reset hidden>Reset checklist</button>
</div>
<div data-checklist>
  {% for group in site.data.checklist_groups %}
  <section aria-labelledby="checklist-{{ group.id }}">
    <h3 id="checklist-{{ group.id }}">{{ group.title }}</h3>
    {% assign items = site.data.checklist | where: "group", group.id %}
    <ul class="checklist">
    {% for item in items %}
    <li><div class="checklist-item">
      <label><input id="{{ item.id }}" type="checkbox"><span>{{ item.label }}</span></label>
      <a href="{{ item.link | relative_url }}">{{ item.link_title }} {% include icon.html name="arrow" %}</a>
    </div></li>
    {% endfor %}
    </ul>
  </section>
  {% endfor %}
</div>
<noscript><p>Enable JavaScript if you want to save progress between visits.</p></noscript>
