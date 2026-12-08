# Content Guidelines

## Article structure

Use Markdown with a title, short overview, why it matters, preventive measures, what to do, when to seek immediate assistance, direct official resources, and references. Put urgent actions first when helpful. Explain local terms in plain English. The `last_reviewed` field is the date the sources were checked. The `reviewers` field lists people who actually reviewed the article and agreed to be named.

```yaml
title: Example article
category: transportation
summary: A short description of the page.
permalink: /guide/transportation/example/
status: draft
last_reviewed: null
reviewers: []
sources: []
tags: [subway]
```

## Editorial status

| Key | Meaning |
| --- | --- |
| `draft` | Work in progress. Keep in `drafts/` or in the articles collection with this status. |
| `needs_verification` | A source, contact, or safety instruction still needs checking. |
| `reviewed` | Checked and approved for publication by the maintainer, awaiting publishing. |
| `published` | Included in site builds and search. A source-check date and references are mandatory. |
| `needs_update` | Withdrawn from site output pending a fresh source check. Update inbound links when changing this status. |

The prototype’s initial source verification is documented in [VERIFICATION.md](VERIFICATION.md). A source check and a human editorial review are separate events.

## Source quality and editorial principles

Use primary sources. Check the claim, contact number, eligibility, operating hours, and service area. For material claims, link the specific official page. Flag information that may change and document conflicts or inaccessible sources. Paraphrase and use direct quotations sparingly.

Distinguish official guidance, practical suggestions, and any future personal accounts. Keep university services in their campus directory. Take care with medical or legal information and refer readers to appropriate professionals and official agencies. Avoid blame, fear-based framing, profiling, and unsupported neighborhood rankings. Institutions remain responsible for maintaining safe environments.

Use descriptive links and appropriate alt text. For any third-party asset, record the author, source, license or permission, and accessibility text. Publish personal accounts only after a future moderation workflow has been approved. Strip identifying information about every person and private residence.


## Verification and translations

A source check means the current official source was consulted. It is distinct from human editorial review or permission to publish. Use [the verification checklist](docs/VERIFICATION_CHECKLIST.md) to track time-sensitive facts and unresolved conflicts. Translation status is independent of article publication status. English changes require [translation reassessment](TRANSLATION_GUIDELINES.md).
