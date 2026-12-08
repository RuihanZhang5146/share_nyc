# AI_README · SHARE NYC

SHARE NYC stands for **Safety, Health, Awareness, Resources and Education**. It is an independent community safety guide for people settling in New York City, especially international students, graduate students, researchers, and visiting scholars. The guide covers NYC-wide services, with Columbia University as the first campus in the university directory. [Live site](https://ruihanzhang5146.github.io/share_nyc/)

The site is built with Jekyll, Liquid, Markdown, YAML, vanilla JavaScript, and CSS. GitHub Pages serves generated files. Search runs in the browser using a generated JSON index. Language preferences, theme, and checklist progress are stored in the reader’s browser.

## Where to look

| Task | Source |
| --- | --- |
| Homepage, navigation, and layout | [`index.md`](index.md), [`_data/navigation.yml`](_data/navigation.yml), [`_layouts/`](_layouts/), [`_includes/`](_includes/) |
| Emergency contacts and printable reference | [`_data/emergency.yml`](_data/emergency.yml), [`emergency/`](emergency/) |
| Campus services and shuttle details | [`_data/universities.yml`](_data/universities.yml), [`universities/`](universities/) |
| Safety guides and article publication | [`guide/`](guide/), [`_articles/`](_articles/), [`_plugins/editorial.rb`](_plugins/editorial.rb) |
| Official resources and reporting | [`_data/resources.yml`](_data/resources.yml), [`_data/reporting.yml`](_data/reporting.yml), [`resources/`](resources/) |
| Scenarios and first-week checklist | [`_data/scenarios.yml`](_data/scenarios.yml), [`_data/checklist.yml`](_data/checklist.yml), [`scenarios/`](scenarios/), [`new-to-nyc/`](new-to-nyc/) |
| Language routing, translation, and search | [`_plugins/localization.rb`](_plugins/localization.rb), [`_data/locales.yml`](_data/locales.yml), [`search-index.json`](search-index.json) |
| Browser behavior and styles | [`assets/js/site.js`](assets/js/site.js), [`assets/js/theme.js`](assets/js/theme.js), [`assets/css/site.css`](assets/css/site.css) |
| Verification, priorities, and roadmap | [`VERIFICATION.md`](VERIFICATION.md), [`docs/RELEASE_READINESS.md`](docs/RELEASE_READINESS.md), [`ROADMAP.md`](ROADMAP.md) |

## How to edit and review

- Edit canonical Markdown, templates, and structured data. Jekyll recreates `_site/` on each build. [`drafts/`](drafts/) contains unpublished material. Articles marked `published` require references and a source-check date to appear on the site and in search.
- For emergency, health, housing, or campus guidance, check the relevant official source before changing numbers, hours, eligibility, service areas, or instructions. A source-check date records when someone checked the source. Human editorial review is recorded separately. [Content guidelines](CONTENT_GUIDELINES.md)
- English is the canonical content at `/`. The additional language routes are `/zh-cn/`, `/ja/`, `/ko/`, `/de/`, `/fr/`, `/es/`, and `/pt-br/`. `_data/localized/<locale>.json` maps English text to translated text. `_data/i18n/<locale>.json` stores interface messages and page review records. `_locales/<locale>/<article-id>.md` stores longer article translations.
- When English content changes, use the export below to inspect the new source revisions and reassess affected translations before updating their revision records. Preserve numbers, service limits, inline links, and placeholders such as `{count}`. `human_reviewed` requires a completed human review and reviewer metadata. [Translation guidelines](TRANSLATION_GUIDELINES.md)
- The local preview displays labeled translation drafts when available. The public build uses `SHARE_PUBLIC_BUILD=1` and shows the English source on safety pages whose translations still need human review. Missing or outdated translations can also trigger the labeled English fallback.
- The community page describes a planned program for sharing practical tips. GitHub issues accept suggestions and corrections about the site. Keep personal information and incident reports out of the repository and issue tracker.

## Build and verify

Run these commands from the repository root with Ruby 3.3+, Bundler, and Python 3 available.

```sh
bundle install
bundle exec jekyll serve
```

For a change that affects paths, resources, or search, check both the ordinary build and the GitHub Pages build. `script/check_site.py` checks generated local URLs, fragments, and search index targets.

```sh
bundle exec jekyll build --strict_front_matter
python3 script/check_site.py _site
SHARE_PUBLIC_BUILD=1 bundle exec jekyll build --strict_front_matter --baseurl /share_nyc
python3 script/check_site.py _site /share_nyc
```

For translation work, export the canonical text, article bodies, and source revisions to `source.json`.

```sh
SHARE_I18N_EXPORT=/tmp/share-localization bundle exec jekyll build --strict_front_matter
```

The [GitHub Pages workflow](.github/workflows/pages.yml) runs by manual dispatch. It uses the base path provided by GitHub Pages and checks local links before deployment. For UI changes, also verify a narrow viewport, keyboard navigation, and the affected language route. [General README](README.md)

## Example review request

> Read `AI_README.md` first. Review the change to the specified route or files and trace the visible copy and links back to their source data. Check English and the affected translations, including whether the public build shows an English fallback. Report concrete findings with repository paths and line numbers, and identify anything you could not verify.
