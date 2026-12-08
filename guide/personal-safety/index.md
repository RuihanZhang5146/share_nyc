---
title: Street & Personal Safety
eyebrow: NYC-wide guidance
summary: Find help for threats, theft, harassment, and other situations on the street.
permalink: /guide/personal-safety/
parent_title: Safety Guide
parent_url: /guide/
nav_section: /guide/
searchable: true
tags: [street safety, robbery, theft, following, stalking, threats, harassment, bias, bystander, walking alone, pedestrian, cycling]
---
<p class="urgent-note">Immediate danger or a crime in progress? <a href="tel:911">Call 911 as soon as you can do so safely.</a></p>

<p>Give your location first, then say what is happening and whether anyone needs medical help. On a 911 voice call, you can ask for an interpreter and say which language you need.</p>
<p><a href="{{ '/emergency/#what-to-say' | relative_url }}">What to say when you call 911</a> · <a href="{{ '/emergency/#interpreter' | relative_url }}">Ask for a 911 interpreter</a></p>

<h2>Find your situation</h2>
{% assign street_cases = site.data.scenarios | where_exp: "item", "item.street_title" %}
<ul>
  {% for item in street_cases %}
  <li><a href="#{{ item.id }}">{{ item.street_title }}</a></li>
  {% endfor %}
</ul>

{% for item in street_cases %}
<section id="{{ item.id }}">
  <h2>{{ item.street_title }}</h2>
  <p>{{ item.action }}</p>
  <p>{{ item.next_step }}</p>
  <p><a class="text-link" href="{{ item.next_url | relative_url }}">{{ item.next_link }} {% include icon.html name="arrow" %}</a></p>
</section>
{% endfor %}

<div markdown="1">
## Walking, biking, and getting home

Plan a route and a backup before a late trip. If you use campus transportation, check operating hours and coverage. See [late-night travel]({{ '/guide/transportation/late-night/' | relative_url }}) or [campus Public Safety contacts]({{ '/universities/' | relative_url }}).

For walking and cycling, use [NYC DOT pedestrian resources](https://www.nyc.gov/html/dot/html/pedestrians/pedestrians.shtml) and [NYC DOT Bike Smart](https://www.nyc.gov/html/dot/html/bicyclists/biketips.shtml) to review local rules and find resources for your trip.

## After an incident

NYPD says you can report a crime and receive police assistance regardless of age or immigration status. You can contact a confidential support service while deciding what to do next. If you choose to keep notes or messages, do so from a safe place.

- [NYPD — How to report a crime](https://www.nyc.gov/site/nypd/services/victim-services/how-to-report-a-crime.page)
- [NYPD — Find your precinct](https://www.nyc.gov/site/nypd/bureaus/patrol/find-your-precinct.page)
- [NYC Office for the Prevention of Hate Crimes — File a report](https://www.nyc.gov/site/stophate/file-a-report/file-a-report.page)
- [NYC Commission on Human Rights — Discriminatory harassment](https://www.nyc.gov/site/cchr/law/discriminatory-harassment.page)
- [Safe Horizon — Stalking support and safety planning](https://www.safehorizon.org/safe-blog/stalking-domestic-violence-family-court/)
- [Safe Horizon — Confidential hotline and chat](https://www.safehorizon.org/hotline)
</div>

<p class="note">Source-checked on <time datetime="2026-12-07">2026-12-07</time>. Human editorial review pending.</p>
