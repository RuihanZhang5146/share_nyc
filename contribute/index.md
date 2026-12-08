---
title: Contribute to SHARE
summary: Suggest a topic, correct a source, or help improve the guide’s accessibility and clarity.
permalink: /contribute/
searchable: true
tags: [GitHub, suggest, edit, contribution, governance, corrections, maintenance]
---
{% assign repo = site.repository_url %}
<p class="urgent-note">Do not report crimes, personal emergencies, or sensitive incidents through GitHub.</p>

<h2 id="github">GitHub project</h2>
{% if repo != blank %}
<p><a class="text-link" href="{{ repo }}">{% include icon.html name="github" %} SHARE GitHub repository {% include icon.html name="external" %}</a></p>
<p>The repository is public. You can browse the code and use a GitHub account to submit feedback or proposed changes.</p>
{% else %}
<p>The repository link will appear here once the maintainer configures access.</p>
{% endif %}

<p>Use GitHub issues to suggest topics or report factual, translation, and accessibility problems. Use pull requests to propose changes.</p>

<h2 id="suggest-a-topic">Suggest a topic</h2>
<p>Describe the question you want the guide to answer and who it would help. If you know of an official resource, include its link. You don’t need to write code.</p>
{% if repo != blank %}<p><a href="{{ repo }}/issues/new?template=suggest-topic.yml">Suggest a safety topic on GitHub</a></p>{% endif %}

<h2 id="corrections">Report incorrect or outdated information</h2>
<p>Include the SHARE page address, the wording that needs attention, and an up-to-date official source if available. Keep personal details and incident descriptions out of issues and pull requests.</p>
{% if repo != blank %}
<ul>
  <li><a href="{{ repo }}/issues/new?template=incorrect-information.yml">Report incorrect information</a></li>
  <li><a href="{{ repo }}/issues/new?template=outdated-information.yml">Report outdated information</a></li>
  <li><a href="{{ repo }}/issues/new?template=accessibility.yml">Report an accessibility issue</a></li>
  <li><a href="{{ repo }}/issues/new?template=feature.yml">Suggest a website feature</a></li>
</ul>
{% endif %}

<div markdown="1">
## Contribution guidelines

1. Propose the change and include the source or context needed to evaluate it.
2. Edit the relevant Markdown or structured data and record what you checked.
3. Open a pull request for source, accessibility, privacy, and editorial review.
4. The maintainer approves publication and schedules a later review of time-sensitive information.

SHARE invites students, researchers, faculty, staff, alumni, and other community members to contribute. See the [project roadmap]({{ '/roadmap/' | relative_url }}) for upcoming work and the [community experiences policy]({{ '/community/' | relative_url }}) for how practical tips could be handled later.
</div>

## Help with translations

Nontechnical contributors can suggest translations, report unclear wording, or volunteer for a review. Identify the language, the English source page, and the passage or correction. Safety-critical changes must preserve contact information, service limits, and the meaning of the English guidance.

{% if repo != blank %}<p><a href="{{ repo }}/issues/new?template=translation.yml">Suggest a translation or correction on GitHub</a></p>{% endif %}

<h2 id="review">Review a guide or test the site</h2>
<p>Tell us which page and language you checked, what you expected, and what happened. For safety or translation feedback, include an official source when available.</p>
{% if repo != blank %}<p><a href="{{ repo }}/issues/new?template=usability-review.yml">Share a review on GitHub</a></p>{% endif %}
