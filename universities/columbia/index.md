---
title: Columbia University
eyebrow: Campus-specific resources
summary: Public safety contacts, late-night travel options, and support services by campus.
permalink: /universities/columbia/
parent_title: University Resources
parent_url: /universities/
nav_section: /resources/
searchable: true
tags: [Columbia, CUIMC, Lamont, Morningside, Manhattanville, shuttle, escort, Lion Safe, public safety]
---
{% assign university = site.data.universities | where: "id", "columbia" | first %}
{% assign shuttle = university.shuttle %}
{% assign lamont = university.lamont %}
{% assign lamont_campus = university.campuses | where: "id", "lamont" | first %}
<p class="note">Columbia University resources are listed for reference. Their inclusion does not imply that Columbia sponsors or endorses SHARE.</p>
<p class="urgent-note">For immediate police, fire, or medical assistance, <a href="tel:911">call 911</a>. Notify your campus Public Safety office when it is safe to do so.</p>

<h2 id="contacts">Public Safety contacts</h2>
<p>Use the campus emergency line to request an urgent campus response. Use the main line for general questions and non-emergency needs. Call 911 first when immediate police, fire, or medical help is needed.</p>
<div class="directory-grid">
  {% for campus in university.campuses %}
    <section class="directory-card">
      <h3>{{ campus.name }}</h3>
      <p>Campus emergency <a href="tel:{{ campus.emergency }}">{{ campus.emergency }}</a></p>
      <p>Main line <a href="tel:{{ campus.main }}">{{ campus.main }}</a></p>
    </section>
  {% endfor %}
</div>
<p><a href="{{ university.contacts_source }}">Official Columbia Public Safety contacts</a></p>

<h2 id="late-night">Leaving campus late</h2>
<p>Before leaving the lab, check last departures, building exits, and any campus-specific escort boundaries. Confirm your route and pickup point while you are still inside.</p>
<h3>Safety escorts</h3>
<ul>
  {% for campus in university.campuses %}
    <li><strong>{{ campus.name }}.</strong> {{ campus.escort }}{% if campus.boundaries %} {{ campus.boundaries }}{% endif %}{% if campus.booking %} <a href="tel:{{ campus.booking }}">Request an escort: {{ campus.booking }}</a>{% endif %}</li>
  {% endfor %}
</ul>
<p><a href="{{ university.escort_source }}">Official campus escort hours, routes, and boundaries</a></p>

<h3 id="shuttle">On-Demand Evening Shuttle</h3>
<p>Columbia Transportation and Via provide free rides for eligible affiliates in designated areas. {{ shuttle.eligibility }} {{ shuttle.coverage }} Use the Evening Shuttle app or call Via at <a href="tel:{{ shuttle.phone }}">{{ shuttle.phone }}</a>.</p>
<table class="hour-table">
  <caption class="sr-only">Published Evening Shuttle hours by month</caption>
  <thead><tr><th scope="col">Months</th><th scope="col">Starts</th><th scope="col">Ends next day</th></tr></thead>
  <tbody>
    {% for hours in shuttle.hours %}
      <tr><th scope="row">{{ hours.months }}</th><td>{{ hours.start }}</td><td>{{ shuttle.end }}</td></tr>
    {% endfor %}
  </tbody>
</table>
<p class="note">{{ shuttle.schedule_note }}</p>
<p>{{ shuttle.operation }} Check the coverage map and booking app for your trip.</p>
<p><a href="{{ shuttle.url }}">Official coverage and booking</a> · <a href="{{ shuttle.schedule_url }}">Monthly operating hours</a> · <a href="{{ shuttle.faq_url }}">Eligibility and FAQs</a></p>

<h3 id="lamont">Lamont-Doherty Earth Observatory</h3>
<p>Lamont is in Palisades, outside NYC. For immediate police, fire, or medical assistance, call <a href="tel:911">911</a> first. Then notify Lamont Safety/Security at <a href="tel:{{ lamont_campus.emergency }}">{{ lamont_campus.emergency }}</a> or extension {{ lamont.extension }} from a campus phone so staff can direct responders.</p>
<p>Check the scheduled Lamont shuttle for current departures. Columbia Transportation can be reached at <a href="tel:{{ lamont.transportation }}">{{ lamont.transportation }}</a>. Dedicated late-night escorts and on-demand rides at Lamont require verification.</p>
<p><a href="{{ lamont.security_url }}">Lamont Safety &amp; Security</a> · <a href="{{ lamont.shuttles_url }}">Columbia shuttle directory</a></p>

<h2>Campus services</h2>
<ul class="article-list">
  {% for service in university.services %}
    <li><h3><a href="{{ service.url }}">{{ service.title }}</a></h3><p>{{ service.summary }}</p></li>
  {% endfor %}
</ul>

<h2 id="campus-reporting">University reporting and confidential support</h2>
<div class="directory-grid">
  {% assign channels = "university_reporting,confidential_support" | split: "," %}
  {% for channel in channels %}
    {% assign item = university[channel] %}
    <section class="directory-card">
      <h3><a href="{{ item.url }}">{{ item.title }}</a></h3>
      <p>{{ item.summary }}</p>
      {% if item.phone %}<p><a href="tel:{{ item.phone }}">{{ item.phone }}</a></p>{% endif %}
    </section>
  {% endfor %}
</div>
<p>See also <a href="{{ '/resources/reporting/' | relative_url }}">NYC reporting and victim support</a>.</p>
<p class="note">Sources checked on <time datetime="{{ university.checked }}">{{ university.checked | date: '%B %-d, %Y' }}</time>. Confirm current coverage, schedules, and eligibility with the linked providers.</p>

<p class="note">Human editorial review pending.</p>
