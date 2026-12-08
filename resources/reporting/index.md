---
title: Reporting and Victim Support
eyebrow: NYC-wide directory
summary: Choose among emergency help, non-emergency reporting, confidential support, and victim assistance.
permalink: /resources/reporting/
parent_title: Official Resources
parent_url: /resources/
nav_section: /resources/
searchable: true
tags: [harassment, hate incidents, bias, discrimination, victim, survivor, crime, Safe Horizon, support]
---
<p class="urgent-note">Call <a href="tel:911">911</a> for immediate danger or a crime in progress.</p>

<h2>Choose a starting point</h2>
<ul>
  <li><a href="#reporting">Non-emergency reporting</a></li>
  <li><a href="#support">Confidential support and victim assistance</a></li>
  <li><a href="#compensation">Help with crime-related expenses</a></li>
  <li><a href="{{ '/universities/columbia/#campus-reporting' | relative_url }}">University reporting and confidential support</a></li>
</ul>

<h2 id="reporting">Non-emergency reporting</h2>
<p>NYPD says people can report a crime and receive police assistance regardless of age or immigration status. You can request an interpreter on a 911 voice call. Ask a provider about language access and confidentiality before sharing sensitive details.</p>
<p>For certain types of incidents, NYPD accepts reports online. Check NYPD’s instructions for eligible reports or contact the local precinct.</p>
<p>When safe, record the time, location, and relevant details. Do not put yourself at risk to collect evidence. For concerns about immigration consequences, ask a qualified legal service or a Family Justice Center for help with your situation.</p>
<div class="directory-grid">
  {% for item in site.data.reporting.reporting %}
    <section class="directory-card">
      <h3>{{ item.title }}</h3>
      <p>{{ item.summary }}</p>
      {% if item.phone %}<p><a href="tel:{{ item.phone }}">{{ item.phone }}</a></p>{% endif %}
      <p><a href="{{ item.url }}">{{ item.link }}</a>{% if item.process %} · <a href="{{ item.process }}">Formal complaint process</a>{% endif %}{% if item.guidance %} · <a href="{{ item.guidance }}">How to report a crime</a>{% endif %}</p>
    </section>
  {% endfor %}
</div>

<h2 id="support">Confidential support and victim assistance</h2>
<p>You can seek help making a safety plan, understanding your options, or getting support before deciding whether to make a police report. Ask a provider about any limits on confidentiality.</p>
<div class="directory-grid">
  {% for item in site.data.reporting.support %}
    <section class="directory-card">
      <h3>{{ item.title }}</h3>
      <p>{{ item.summary }}</p>
      {% if item.phone %}<p><a href="tel:{{ item.phone }}">{{ item.phone }}</a></p>{% endif %}
      <p><a href="{{ item.url }}">{{ item.link }}</a></p>
    </section>
  {% endfor %}
</div>
<p>For university administrative reporting or campus support, see <a href="{{ '/universities/columbia/#campus-reporting' | relative_url }}">Columbia’s campus-specific resources</a>.</p>
<h2 id="compensation">Help with crime-related expenses</h2>
<p>New York State’s Office of Victim Services may reimburse certain out-of-pocket costs for eligible victims of crimes that occur in the state. Ask the office or a victim assistance provider about eligibility and the records you may need.</p>
<p><a href="https://ovs.ny.gov/victim-compensation">New York State victim compensation guidance</a></p>
<p class="note">Sources checked on <time datetime="{{ site.data.reporting.checked }}">{{ site.data.reporting.checked | date: '%B %-d, %Y' }}</time>.</p>

<p class="note">Human editorial review pending.</p>
