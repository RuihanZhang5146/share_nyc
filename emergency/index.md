---
title: Emergency Resources
eyebrow: NYC-wide guidance
summary: Know which number to call, how to describe your location, and where to find campus contacts.
permalink: /emergency/
nav_section: /emergency/
wide: true
searchable: true
tags: [911, 311, 988, fire, emergency, phone, ambulance, police, mental health, suicide, interpreter, gas, carbon monoxide, poisoning, text-to-911]
---
{% assign contacts = site.data.emergency %}
{% include emergency-cards.html %}

<div class="prose">
  <h2 id="which-number">Which number should I use?</h2>
  <p class="urgent-note">For immediate physical danger or a life-threatening medical emergency, call 911.</p>
  {% for contact in contacts.contacts %}
    <h3>{{ contact.title }}</h3>
    <p>{{ contact.details }}</p>
    <p><a href="{{ contact.href }}">{{ contact.action | replace: ' or text', '' }}</a>{% if contact.sms %} · <a href="{{ contact.sms }}">Text 988</a> · <a href="{{ contact.chat }}">Chat with a counselor</a>{% endif %}{% if contact.outside_nyc %} · <a href="tel:{{ contact.outside_nyc }}">Reach NYC311 from outside NYC: {{ contact.outside_nyc }}</a>{% endif %}</p>
    <p><a href="{{ contact.source }}">{{ contact.source_title }}</a></p>
  {% endfor %}
  <p>Call 911 first for immediate emergencies. Once safe, you can also notify campus Public Safety. Use the <a href="{{ '/universities/' | relative_url }}">university directory</a> to find the correct campus contact.</p>

  <h2 id="what-to-say">What to say when you call 911</h2>
  <ol>
    <li>Give the location first. Name the borough, address or cross streets, and any entrance, floor, or room details.</li>
    <li>Say what is happening and what help is needed. Give a callback number if asked.</li>
    <li>Answer the dispatcher’s questions and stay on the line until they tell you to hang up.</li>
  </ol>
  {% include emergency-phrases.html phrases=contacts.phrases %}
  <p>On transit, give the station, train line and direction, and car number if you can see it. On a bus, give the route and nearest intersection.</p>
  <p><a class="text-link" href="{{ '/guide/transportation/getting-help/' | relative_url }}">How to get help on transit {% include icon.html name="arrow" %}</a></p>

  <h2 id="text-911">Text-to-911 in New York City</h2>
  <p>Call 911 whenever you can. If you cannot safely speak or make a voice call, NYC supports Text-to-911 in English and Spanish in all five boroughs.</p>
  <ol>
    <li>Start a regular SMS to 911. Enter the number without spaces or hyphens.</li>
    <li>Send your full address, cross streets if known, and borough. Describe what is happening and what help you need.</li>
    <li>Use complete words. Answer the dispatcher’s questions and let the dispatcher end the conversation.</li>
  </ol>
  <p>Use a one-to-one text. Avoid group messages, photos, videos, GIFs, and emojis.</p>
  <p><a href="{{ contacts.text911.href }}">Open a text to 911</a> · <a href="{{ contacts.text911.source }}">NYC Text-to-911 instructions</a></p>

  <h2 id="interpreter">Calling 911 when English is not your first language</h2>
  <p>NYC 911 voice callers can request an interpreter. Give your location if you can, say which language you need, and stay on the line. This site’s languages and the services offered by phone, text, or chat may differ.</p>
  {% include emergency-phrases.html phrases=contacts.interpretation.phrases %}
  <p><a href="{{ contacts.interpretation.source }}">NYPD guidance on language assistance</a></p>

  <h2 id="residential">Residential emergencies</h2>
  <h3 id="fire">Fire, smoke, and evacuation</h3>
  <p>Call 911 for fire or dangerous smoke. Whether you should leave or stay in place depends on building construction, where the fire is, and whether your exit is safe. Follow your building’s fire safety plan and the dispatcher or firefighters. Do not enter a smoke-filled hallway. Learn your building’s plan and exits in advance.</p>
  <p><a href="{{ contacts.residential.fire }}">NYC Emergency Management fire guidance</a> · <a href="{{ contacts.residential.housing }}">NYC HPD fire safety</a> · <a href="{{ contacts.residential.fire_department }}">FDNY Smart</a></p>

  <h3 id="gas">Suspected natural gas leak</h3>
  <p>Leave the building immediately. Inside, avoid using phones, switches, appliances, or flames. From a safe distance outside, call 911, then call the building’s gas provider. Do not try to find the leak.</p>
  <p><a href="{{ contacts.residential.gas }}">NYC311 gas leak guidance</a></p>

  <h3 id="carbon-monoxide">Carbon monoxide alarm</h3>
  <p>If a carbon monoxide alarm sounds, get out immediately and call 911 from outside.</p>
  <p><a href="{{ contacts.residential.housing }}">NYC HPD alarm guidance</a></p>

  <h3 id="poisoning">Possible poisoning</h3>
  <p>Call 911 if the person is unconscious, having a seizure, or having trouble breathing. If the person is awake and alert after a possible exposure, call the NYC Poison Center immediately, even if there are no symptoms.</p>
  <p><a href="{{ contacts.poison.href }}">{{ contacts.poison.number }}</a> · <a href="{{ contacts.poison.source }}">NYC Poison Center, available 24/7</a></p>

  <h2 id="prepare">Prepare before an emergency</h2>
  <p>Save essential numbers, learn the addresses and entrances of your home and workplace, and choose someone you trust to contact. Check building-specific procedures for evacuation and accessible assistance.</p>
  <p><a href="https://a858-nycnotify.nyc.gov/notifynyc/">Sign up for Notify NYC</a> · <a href="{{ '/universities/' | relative_url }}">Find university alerts</a> · <a href="{{ '/emergency/contact-sheet/' | relative_url }}">Printable emergency contact sheet</a></p>
  <p class="note">Source-checked on <time datetime="{{ contacts.checked }}" translate="no">{{ contacts.checked }}</time>. Human editorial review pending.</p>
</div>
