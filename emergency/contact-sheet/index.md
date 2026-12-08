---
title: Emergency Contact Sheet
summary: A short NYC emergency reference to print or save.
permalink: /emergency/contact-sheet/
parent_title: Emergency Resources
parent_url: /emergency/
nav_section: /emergency/
searchable: true
tags: [print, offline, 911, 311, 988, contacts]
---
{% assign contacts = site.data.emergency %}
<ul class="article-list">
  {% for contact in contacts.contacts %}
  <li><h2><a href="{{ contact.href }}">{{ contact.action | replace: ' or text', '' }}</a></h2>
    <p>{{ contact.title }}</p>{% if contact.sms %}<p><a href="{{ contact.sms }}">Text 988</a></p>{% endif %}</li>
  {% endfor %}
  <li><h2>NYC Poison Center</h2><p><a href="{{ contacts.poison.href }}">{{ contacts.poison.number }}</a></p></li>
</ul>
<p>Call 911 whenever you can. If you cannot make a voice call, NYC Text-to-911 works in English and Spanish in the five boroughs. Give your location first.</p>
<p><a href="{{ '/emergency/#text-911' | relative_url }}">Text-to-911 instructions</a> · <a href="{{ '/universities/' | relative_url }}">Campus Public Safety numbers</a></p>
<p>Use your browser’s print command to print this sheet or save it as a PDF.</p>
<button class="button button-primary print-button" type="button" data-print hidden>Print contact sheet</button>

<p class="note">Human editorial review pending.</p>
