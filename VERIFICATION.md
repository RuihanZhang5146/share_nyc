# Verification notes

## December 7, 2026 source check

The demonstration uses U.S. and NYC emergency numbers, sources from the official providers, and the public Columbia directory. The dates on the site indicate source checks. No human review is recorded for the initial articles.

| Topic | Evidence checked |
| --- | --- |
| 911 and NYC311 | [National 911 Program](https://www.911.gov/calling-911/) and [About NYC311](https://portal.311.nyc.gov/about-nyc-311/). Verified the difference between immediate emergencies and non-emergency City services, NYC311 availability, and its outside-NYC number. |
| Crisis support | U.S. crisis contact details from the 988 Suicide & Crisis Lifeline directory. |
| Subway response | [MTA emergency preparedness](https://www.mta.info/safety-and-security/emergency-preparedness), [riding the subway](https://www.mta.info/guides/riding-the-subway), and [MTA safety and security](https://www.mta.info/safety-and-security). Checked conductor board, Help Points, onboard intercom coverage, reporting, and track guidance. |
| Columbia contacts and escorts | [Public Safety contacts](https://publicsafety.columbia.edu/content/emergency-contacts), [campus escort program](https://publicsafety.columbia.edu/safetyescorts), and [Lamont Safety & Security](https://lamont.columbia.edu/campus-services/safety). Checked all four campus numbers and the distinct escort information published by campus. |
| Columbia travel and apps | [Evening Shuttle](https://transportation.columbia.edu/eveningshuttle), [monthly start times](https://transportation.columbia.edu/content/evening-shuttle-service-monthly-start-times), [eligibility FAQ](https://transportation.columbia.edu/content/demand-evening-shuttle-frequently-asked-questions-faqs), and [Lion Safe](https://publicsafety.columbia.edu/app). Use the seasonal schedule over older fixed-hours references. |
| Reporting and support | [NYPD crime reporting](https://www.nyc.gov/site/nypd/services/victim-services/how-to-report-a-crime.page), [CCHR complaint process](https://www.nyc.gov/site/cchr/enforcement/complaint-process.page), [NYC hate crime reporting](https://www.nyc.gov/site/stophate/file-a-report/file-a-report.page), [Safe Horizon](https://www.safehorizon.org/hotline), [NYC Family Justice Centers](https://access.nyc.gov/programs/family-justice-centers/), and [CVAP](https://www.nyc.gov/site/nypd/services/victim-services/cvap.page). |
| Columbia support | [Office of Institutional Equity](https://institutionalequity.columbia.edu/content/report-incident-or-concern) and [Survivor Advocacy](https://www.health.columbia.edu/content/survivor-advocacy). University reporting and confidential advocacy appear as separate services. |

The NYC skyline illustration, logo, and transit diagram are original project artwork. The transit illustration is schematic. The MTA preparedness reference provides photographs of actual equipment. No third-party photography is embedded.

## Open items before a public release

- Confirm Lamont after-hours escort and on-demand transportation coverage with Campus Security. The prototype links scheduled transportation and the verified security contact.
- Confirm the listed Lamont Facilities number and separate Safe Horizon crime-victims line with their providers before adding them. The currently published Safe Horizon NYC Hotline and the Lamont Safety/Security line are included.
- Recheck the Columbia OIE online form and use the current instructions from OIE. The source check found a temporary outage.
- Complete and review the article outlines in `drafts/`. The public prototype points to official resources for topics in development.
- Confirm the owner’s approval of licensing, private repository issue access, and intended Pages visibility. Complete human editorial review, especially of time-sensitive services, before public release.

This project does not call helpline numbers during tests. The browser check confirms that configured emergency links use the telephone scheme.

## Prototype checks

- Jekyll built successfully at the root and at the GitHub Pages project path `/share_nyc/`. Checked 19 HTML pages, 25 search entries, and 930 local references in each build.
- Chromium rendered every route at widths from 320 to 1440 pixels with no horizontal overflow.
- Browser interactions passed for skip navigation, menu, search, theme persistence, scenario deep links, checklist persistence and reset, and navigation with JavaScript disabled. Emergency telephone links and the campus number and shuttle table markup were checked.
- Axe found no WCAG 2.0 or 2.1 A/AA violations on 10 key pages in desktop light and mobile dark modes.
- Verified that draft, needs verification, reviewed, and needs update articles stay out of generated pages and search. The build rejected a published article with missing source fields.


## v0.2

See the [maintained verification checklist](docs/VERIFICATION_CHECKLIST.md) for current source checks, changes to the evening shuttle treatment, and remaining review tasks.

## December 8, 2026 guide additions

- [Digital and financial safety](guide/digital-safety/index.md) uses FTC guidance on phishing, impersonation, job scams, payments, and account recovery, plus IdentityTheft.gov and official Apple and Google device guidance. Rental questions link to the existing housing guide.
- [Environmental and weather safety](guide/weather/index.md) uses NYC Emergency Management, NYC Health, AirNow, the National Weather Service, and official City and MTA alerts. Current alerts, air quality, and cooling center hours come from the linked services.
- [Reporting and victim support](resources/reporting/index.md) adds a starting-point list, checks the scope of online police reporting against NYPD, and links to the New York State Office of Victim Services for compensation eligibility and documents.
- Human editorial and translation review remain pending for these additions.
