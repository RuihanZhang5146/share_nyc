# SHARE v0.2 implementation report

## What changed

- Applied an independent teal palette to the existing Jekyll site and skyline. Added a global 911 telephone link and a separate emergency-guide link. Tightened the mobile homepage and enlarged touch controls and card copy.
- Added NYC Text-to-911 and voice interpretation instructions, bilingual emergency phrases, gas and carbon monoxide instructions, building-specific fire guidance, NYC Poison Center information, and a printable contact sheet.
- Clarified Help Point and train intercom functions, when to alert the crew, the track-entry prohibition, the limited role of the emergency brake, reporting options, and the MTA late-night bus rules.
- Rechecked Columbia campus lines and escort availability. Added guard booths and emergency call boxes. Used Columbia Transportation’s official monthly table for September, 7 p.m.–3 a.m., as requested by the project owner. Separated OIE administrative reporting from confidential advocacy.
- Expanded to 16 scenarios and 16 onboarding tasks. Language switching retains route context and stable checklist progress. Search uses one index per locale with English and translated keywords.
- Added translation guidance, a GitHub issue form, PR checks, a verification checklist, and a changelog. Project access remains through the private Cloud preview.

## Translation coverage

| Language | Locale | Build coverage | Editorial state |
| --- | --- | --- | --- |
| English | en | 20 pages including 3 transport articles | Canonical source. Human editorial review remains pending for safety pages. |
| 简体中文 | zh-CN | 20 pages including 3 transport articles | Machine translation. Human review pending. |
| 日本語 | ja | 20 pages including 3 transport articles | Machine translation. Human review pending. |
| 한국어 | ko | 20 pages including 3 transport articles | Machine translation. Human review pending. |
| Deutsch | de | 20 pages including 3 transport articles | Machine translation. Human review pending. |
| Français | fr | 20 pages including 3 transport articles | Machine translation. Human review pending. |
| Español | es | 20 pages including 3 transport articles | Machine translation. Human review pending. |
| Português (Brasil) | pt-BR | 20 pages including 3 transport articles | Machine translation. Human review pending. |

Translated pages include notices and an English-source link. English phrases for use with emergency dispatchers, some official names, addresses, and time labels remain in English. Locale output is generated at build time from local translation data and separate Markdown articles. The public build uses an English fallback for unreviewed safety pages and their search descriptions.

## Tests

- Jekyll root, `/share_nyc/`, and gated public builds succeeded. The translated prototype passed local link checks across 160 HTML pages, 320 search entries, and 11,852 local references.
- Checked 60 official external links for successful responses.
- Ran 168 viewport cases on the homepage, emergency page, and Columbia directory across eight languages and seven widths from 320 to 1,440 CSS pixels. No horizontal overflow was detected.
- Verified an actual 200% Chromium page-zoom setting on the same three pages across eight languages, for 24 cases.
- Ran 32 automated axe scans on the homepage and emergency page in all eight languages, in desktop light mode and mobile dark mode, using WCAG A/AA rule tags through 2.2. The final scans reported no violations. Browser checks also covered keyboard navigation, anchor-preserving language switching, telephone link markup, no-script navigation, localized search, theme and language preferences, and checklist persistence and reset.
- Tested that draft pages stay out of search, missing and changed-source translations fall back visibly, and the public-build safety fallback applies to page content and search descriptions.

## Remaining verification and next steps

Human editorial and translation review, physical-device dialer and assistive-technology tests, and occasional service changes remain open. Prioritize safety instructions and exceptions, especially track and evacuation warnings, language access, and service limits. Recheck Lamont after-hours options, the separate Safe Horizon line, and changes to OIE reporting. [Verification checklist](VERIFICATION_CHECKLIST.md)

## Modified files

- Added `.github/ISSUE_TEMPLATE/translation.yml`
- Updated `.github/PULL_REQUEST_TEMPLATE.md`
- Updated `.github/workflows/pages.yml`
- Added `CHANGELOG.md`
- Updated `CONTENT_GUIDELINES.md`
- Updated `CONTRIBUTING.md`
- Updated `GOVERNANCE.md`
- Updated `Gemfile`
- Updated `Gemfile.lock`
- Updated `README.md`
- Updated `ROADMAP.md`
- Updated `SECURITY.md`
- Added `TRANSLATION_GUIDELINES.md`
- Updated `VERIFICATION.md`
- Updated `_articles/transportation/getting-help.md`
- Updated `_articles/transportation/late-night.md`
- Updated `_articles/transportation/platform-safety.md`
- Updated `_config.yml`
- Updated `_data/checklist.yml`
- Updated `_data/editorial.yml`
- Updated `_data/emergency.yml`
- Added `_data/i18n/de.json`
- Added `_data/i18n/en.json`
- Added `_data/i18n/es.json`
- Added `_data/i18n/fr.json`
- Added `_data/i18n/ja.json`
- Added `_data/i18n/ko.json`
- Added `_data/i18n/pt-BR.json`
- Added `_data/i18n/zh-CN.json`
- Added `_data/locales.yml`
- Added `_data/localized/de.json`
- Added `_data/localized/es.json`
- Added `_data/localized/fr.json`
- Added `_data/localized/ja.json`
- Added `_data/localized/ko.json`
- Added `_data/localized/pt-BR.json`
- Added `_data/localized/zh-CN.json`
- Updated `_data/reporting.yml`
- Updated `_data/resources.yml`
- Updated `_data/scenarios.yml`
- Added `_data/search_guides.yml`
- Updated `_data/universities.yml`
- Updated `_includes/emergency-cards.html`
- Added `_includes/emergency-entry.html`
- Added `_includes/emergency-phrases.html`
- Updated `_includes/header.html`
- Added `_includes/language.html`
- Updated `_includes/topic-cards.html`
- Updated `_layouts/article.html`
- Updated `_layouts/default.html`
- Updated `_layouts/home.html`
- Added `_locales/de/getting-help.md`
- Added `_locales/de/late-night.md`
- Added `_locales/de/platform-safety.md`
- Added `_locales/es/getting-help.md`
- Added `_locales/es/late-night.md`
- Added `_locales/es/platform-safety.md`
- Added `_locales/fr/getting-help.md`
- Added `_locales/fr/late-night.md`
- Added `_locales/fr/platform-safety.md`
- Added `_locales/ja/getting-help.md`
- Added `_locales/ja/late-night.md`
- Added `_locales/ja/platform-safety.md`
- Added `_locales/ko/getting-help.md`
- Added `_locales/ko/late-night.md`
- Added `_locales/ko/platform-safety.md`
- Added `_locales/pt-BR/getting-help.md`
- Added `_locales/pt-BR/late-night.md`
- Added `_locales/pt-BR/platform-safety.md`
- Added `_locales/zh-CN/getting-help.md`
- Added `_locales/zh-CN/late-night.md`
- Added `_locales/zh-CN/platform-safety.md`
- Added `_plugins/localization.rb`
- Updated `about/index.md`
- Updated `assets/css/site.css`
- Updated `assets/icons.svg`
- Updated `assets/images/favicon.svg`
- Updated `assets/images/nyc-line.svg`
- Updated `assets/js/site.js`
- Updated `contribute/index.md`
- Added `docs/UPDATE_0_2.md`
- Added `docs/VERIFICATION_CHECKLIST.md`
- Added `emergency/contact-sheet/index.md`
- Updated `emergency/index.md`
- Updated `guide/index.md`
- Updated `guide/transportation/index.md`
- Updated `resources/reporting/index.md`
- Updated `script/check_site.py`
- Updated `search-index.json`
- Updated `universities/columbia/index.md`
- Updated `universities/index.md`
