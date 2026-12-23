# Dependabot_from_Github_discovered_vulnerabilities

Last updated: 2026-12-23 (generated from the GitHub REST API)

Open Dependabot alerts for `justanotherdevEu/Not-My-Repos`, sorted by severity.

## Contents

- `dependabot_open_alerts.csv`: one row per open alert (568 at generation time).

## Columns

| Column | Meaning |
|---|---|
| severity | GitHub advisory severity: critical, high, medium, low |
| cve / ghsa | Advisory identifiers (`cve` is empty when GitHub has none) |
| ecosystem / package | Dependency ecosystem and package name |
| manifest_path | File that declares the dependency, as recorded by GitHub |
| first_patched_version | First version that fixes it, when known |
| summary | Advisory summary |
| alert_url | Alert page in this repo (requires repo access) |
| created_at | When GitHub opened the alert |
| poc_urls | Empty: the Dependabot API has no PoC field and no PoC lookup was run |

## Counts (open alerts)

| Repo folder | Alerts |
|---|---|
| BillionMail | 409 |
| shannon | 159 |
| Total | 568 (critical 18, high 248, medium 242, low 60) |

## Caveats

- `manifest_path` values are the paths GitHub recorded on 2026-12-21, before the
  repos moved into category folders. Paths are now `Marketing/BillionMail/...`
  and `Cybersecurity_Pentesting/shannon/...`.
- An earlier count of 175 (108 shannon / 67 BillionMail) was reported before this
  export. It is not reconciled with the 568 in this file; the difference has not
  been investigated.
- CVE URLs: `https://nvd.nist.gov/vuln/detail/<CVE>` or
  `https://github.com/advisories/<GHSA>` can be built from the columns.
- PoC links are not included. Searching each CVE is a separate step.
