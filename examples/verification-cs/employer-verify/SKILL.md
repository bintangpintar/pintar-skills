---
name: employer-verify
description: "Use on 'cek employer baru', 'verify employers', or when an export of unverified employer signups is dropped in. Runs local pre-checks and sorts each account green, amber or red with reasons. A human makes the final call."
---

# employer-verify

## When to use

- Daily verification of new employer or business accounts.

## Setup

- `verifikasi/inbox/*.csv`: the admin-panel export. Output: `verifikasi/out/YYYY-MM-DD_checked.csv` with added columns.
- `reference/known_phones.csv`: phones on verified and blocked accounts (fresh daily export).
- `reference/rules.md`: red-flag rules and thresholds, owned by the team lead. Never invent thresholds.

## Tools that help

- python-phonenumbers https://github.com/daviddrysdale/python-phonenumbers
- disposable-email-domains https://github.com/disposable-email-domains/disposable-email-domains
- tldextract https://github.com/john-kurkowski/tldextract
- python-whois https://github.com/richardpenman/whois
- RapidFuzz https://github.com/rapidfuzz/RapidFuzz

## Steps

1. Phone: normalise to +62 with phonenumbers; flag invalid; look it up in known_phones (blocked account = red; verified account at a different company = red).
2. Email: flag disposable domains (red) and free mail for a registered company (amber); extract the root domain.
3. Domain age via WHOIS (cache results). Thresholds from rules.md.
4. Company name: fuzzy match against the email or website domain and against known brands (look-alike = red).
5. Registration number: format check only.
6. Write risk_level (green / amber / red) and plain reasons per row.

## Rules

- Registry lookups (for example ahu.go.id) are done by the human in their own browser. You may read the page they opened and copy the result into the row.
- Individual-owner registrations that are not in the company registry go to a separate path, not straight to pending or blocked.
- Every confirmed fraud case becomes a new rule in rules.md after the lead approves.

## Never

- Write verified or blocked back to the admin panel.
- Get around a captcha or script a government registry.
- Send follow-up messages. Draft them only.
- Put applicant names, phones or IDs into web searches.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
