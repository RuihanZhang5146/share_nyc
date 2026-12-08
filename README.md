# Project SHARE

**Safety, Health, Awareness, Resources and Education**

SHARE is an independent community guide for students and researchers living in New York City. The demonstration covers emergency contacts, transportation, common situations, a Columbia resource directory, and a New to NYC checklist.

## Local preview

Install Ruby 3.3+, Bundler, and the build tools needed by Ruby gems. Run these commands from the repository root.

```sh
bundle install
bundle exec jekyll serve
```

Open http://localhost:4000/. The site uses Jekyll, Markdown, YAML, CSS, and vanilla JavaScript. The browser stores the checklist and theme locally. All assets are served with the site.

## Verify the build and links

The default build uses the root path. To simulate the GitHub project path and check generated HTML and search links, run the following commands.

```sh
bundle exec jekyll build --strict_front_matter --baseurl /share_nyc
python3 script/check_site.py _site /share_nyc
```

To preview the project path locally, run `bundle exec jekyll serve --baseurl /share_nyc` and open http://localhost:4000/share_nyc/.

For interface changes, check desktop and mobile widths, tab order and focus visibility, menu and search dismissal with Escape, light and dark contrast, and operation without JavaScript. Exercise the scenario deep links and confirm the checklist persists after a reload. See [verification notes](VERIFICATION.md) for source checks and open content tasks.

## Edit content

- `_articles/` contains Markdown guides. The editorial hook publishes and indexes only articles with `status: published`, a source-check date, and references.
- `drafts/` contains work in progress and stays out of site output. The [content guidelines](CONTENT_GUIDELINES.md) describe the review states.
- `_data/` contains emergency information, campus entries, scenarios, onboarding items, and official resources.
- `guide/`, `resources/`, and `universities/` contain the section entry points.
- `_layouts/` and `_includes/` control presentation. `assets/` contains styles, scripts, illustrations, and locally served fonts.

New campus directories can reuse the data structure in `_data/universities.yml`. Add further languages through the locale registry and translation files, keeping article identifiers and review metadata consistent.

## GitHub Pages after approval

The existing repository address is configured in `_config.yml`. The repo is private. Confirm the owner’s approval, plan eligibility, and the site visibility shown in GitHub Pages settings before publishing. A private repository can have a public Pages site.

1. From the repository’s **Settings → Pages**, select **GitHub Actions** as the source.
2. Under **Actions**, manually run **Publish SHARE to GitHub Pages** on the approved branch. The workflow builds at the base path reported by GitHub Pages and checks internal links before deployment.
3. Open the deployment URL and recheck emergency links, search, and assets at the reported site path.

Use the Actions build because the site has a local editorial Jekyll hook. The workflow publishes only when manually run. A new repository should update `repository_url` in `_config.yml`.

## Ownership and licensing

The project is intended for open-source collaboration. The owner should approve the MIT license for original website code and CC BY 4.0 for original educational content before either license is applied. The Inter font retains its own [SIL Open Font License](assets/fonts/INTER-LICENSE.txt). External agency content and assets retain their own terms. Record provenance and reuse permission before adding any external asset.

See [Contributing](CONTRIBUTING.md), [Governance](GOVERNANCE.md), and the [Roadmap](ROADMAP.md).


## Locales

English keeps the canonical root URLs. The additional language prefixes are `/zh-cn/`, `/ja/`, `/ko/`, `/de/`, `/fr/`, `/es/`, and `/pt-br/`. See [Translation Guidelines](TRANSLATION_GUIDELINES.md) for source exports, metadata, and review. The private preview includes labeled draft translations. The manual Pages workflow uses `SHARE_PUBLIC_BUILD=1` to display an English fallback on safety pages with pending human translation review.
