---
title: Public Transportation
eyebrow: Safety Guide
summary: Find your way on NYC transit, get help on trains and platforms, and plan trips that run late.
permalink: /guide/transportation/
parent_title: Safety Guide
parent_url: /guide/
nav_section: /guide/
searchable: true
tags: [subway, MTA, train, bus, directions, ride, commute]
---
<p class="urgent-note">For immediate danger on transit, call 911 and alert MTA staff. At a station, you can use a Help Point. On a train, look for the emergency intercom where available.</p>

## Read the guide

<ul class="article-list">
{% assign transport = site.articles | where: "category", "transportation" | sort: "order" %}
{% for article in transport %}
  <li><h3><a href="{{ article.url | relative_url }}">{{ article.title }}</a></h3><p>{{ article.summary }}</p></li>
{% endfor %}
</ul>

## Start with the MTA

Check the [subway and bus maps](https://www.mta.info/maps) and [MTA service alerts](https://www.mta.info/guides/service-alerts) before traveling. For guidance on directions, access, and paying the fare, see the MTA’s [subway guide](https://www.mta.info/guides/riding-the-subway) and [bus guide](https://www.mta.info/guides/riding-the-bus).

For unsafe conditions, reporting options, and emergency contacts, use the [MTA safety and security page](https://www.mta.info/safety-and-security).

## Accessibility and extreme heat

Check [MTA accessibility resources](https://www.mta.info/accessibility) and [current elevator and escalator status](https://www.mta.info/elevator-escalator-status) before heading to the station.

If you feel unwell in a very hot station, move to a cooler place if you can do so safely and tell MTA staff. Call 911 for confusion, collapse, or other signs of a serious heat emergency. During extreme heat, plan breaks in cooler places and drink water regularly. [NYC Health hot weather guidance](https://www.nyc.gov/site/doh/health/emergency-preparedness/emergencies-extreme-weather-heat.page)
