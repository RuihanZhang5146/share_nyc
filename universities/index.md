---
title: University Resources
eyebrow: Campus directory
summary: Find campus-specific safety, transportation, health, and reporting services.
permalink: /universities/
nav_section: /resources/
searchable: true
tags: [university, campus, students, public safety, escorts, Columbia]
---
<p>Columbia University is the first institution covered by SHARE. Additional university directories are planned. If your institution is not listed, consult its official public safety website. Call 911 for immediate emergencies.</p>
<div class="directory-grid">
  {% for university in site.data.universities %}
    <section class="directory-card">
      <h2><a href="{{ university.url | relative_url }}">{{ university.name }}</a></h2>
      <p>{{ university.location }}</p>
      <a class="text-link" href="{{ university.url | relative_url }}">View campus resources {% include icon.html name="arrow" %}</a>
    </section>
  {% endfor %}
</div>
<p class="note">SHARE is an independent educational project. References to campus services do not imply institutional affiliation or endorsement.</p>
