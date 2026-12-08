# Translating SHARE

English is the canonical source. The same NYC phone numbers, service boundaries, operating hours, sources, routes, and checklist IDs apply in every language. Preserve official names where readers need to recognize an organization, and retain the English examples for use with 911 dispatchers.

## Files and routes

- `_data/locales.yml` registers native language names, URL prefixes, and direction. English keeps its existing unprefixed URLs.
- `_data/i18n/<locale>.json` holds interface messages and the translation status of data-backed pages. JavaScript message placeholders such as `{count}` and `{total}` must survive translation.
- `_data/localized/<locale>.json` maps canonical English text to localized text. Shared text, data-backed cards, metadata, and search captions reuse these entries. Contact URLs and numbers come from canonical structured data.
- `_locales/<locale>/<article-id>.md` holds each long-form article translation. Preserve inline links, stable anchors, and figures. Use the article ID in the English article’s front matter.
- The selector uses corresponding localized routes. The localized search index combines translated text with English titles, official names, and query aliases.

## Reassessment and human review

Run an export for the current English source and a normal local preview for the resulting pages.

```sh
SHARE_I18N_EXPORT=/tmp/share-localization bundle exec jekyll build
bundle exec jekyll serve
```

Use `source.json` in the export directory to get current English strings, article IDs, and source revisions. When English content or structured data changes, the revision changes. A missing or stale translation falls back to labeled English while reassessment is in progress. Update the translation against current English and official sources before recording the new source revision.

Supported translation statuses are `translation_pending`, `machine_translated`, `human_review_pending`, `human_reviewed`, and `translation_needs_update`. The private prototype displays machine translations with a notice. Set `human_reviewed` only after a human translator has checked the complete page and consented to attribution. Record `translation_reviewed_by` and `translation_reviewed_date` without including private contact details. The Pages workflow uses a public-build gate that falls back to English for safety pages without human-reviewed translations.

For safety-critical copy, compare each instruction, prohibition, number, hour, exception, and service boundary with the English source. Check official vocabulary for the locale. Confirm that the translated page still says to use NYC services and accurately describes the languages available by each contact method. Check the result at narrow widths and with keyboard navigation.

People can submit missing-translation reports and suggested revisions through the translation issue form. Share the route, wording, and source. Keep incident reports and personal details out of the repository.
