---
name: writing-anonymized-case-study
description: Use when adding, rewriting, renaming, or reviewing case studies under _projects/ (URLs /case-studies/), including anonymization checks, slug redirects, metrics clearance, and cross-links to services.
---

# Writing an anonymized case study

## Overview

Case studies prove platform / SRE / FinOps judgment without naming employers or clients. Sector + constraint language carries credibility; unique org fingerprints destroy trust and create clearance risk.

**Collection path:** `_projects/<slug>.md` → public URL `/case-studies/<slug>/` (Jekyll collection `projects`).

## When to use

- New case study request
- Rewriting existing `_projects/*.md` for anonymity
- Renaming slugs that still encode client/product identity
- Reviewing a PR that touches case-study copy, cards, or redirects

## Front matter contract

```yaml
---
layout: case-study
name: Short outcome-oriented title
description: One-line summary for cards and SEO.
client_context: Sector + constraints; no org names.
challenge: What was breaking or at risk.
approach: What you did (systems, practices) — tools OK if commodity.
outcome: What changed; quantify only if cleared.
metrics:
  - Cleared metric phrasing
services:
  - finops-ai   # existing service slugs
role: Your role (generic title OK)
technologies:
  - AWS
  - Kubernetes
featured: true   # or false — homepage selected list
---
```

Optional body markdown appears after the structured sections. Quote YAML values that contain `: `. Never put Liquid `{{ }}` in front matter.

## Anonymization rules

**Allowed**

- Sector: fintech, regulated payments, multi-account cloud estate, platform team at scale
- Commodity tech: AWS, EKS, Kubernetes, Terraform, Istio, GitOps, S3, EC2
- Generic roles: DevOps & SRE Manager, Staff Platform Engineer
- Cleared quantitative outcomes (e.g. “20% lower monthly AWS bill”) only after Henrique confirms

**Forbidden**

- Employer or client legal/brand names
- Unique internal product names, codenames, or frameworks that Google to the org
- Public URLs of client systems or niche open-source tied to one company
- Slugs that encode a client (`idlc`, vendor product-as-client, year+employer tells)
- Side-by-side clues that, with founder/about copy, re-identify the org — if founder page already maps the story, do not add more fingerprints here; flag the collision instead of “fixing” by adding names

**Smell test:** If a peer who knows the Brazilian fintech scene could name the company from the page alone, rewrite.

## Writing sequence

1. **Pick a generic slug** — kebab-case, durable (`finops-multi-account`, `k8s-canary`, `incident-management`).
2. **Draft structured fields** — context → challenge → approach → outcome; keep each to one tight paragraph unless complexity needs a short list in the body.
3. **Strip fingerprints** — search the draft for proper nouns, vendor-as-client, and links; remove or generalize.
4. **Metrics** — if a number is not cleared, either omit it or leave qualitative wording and add `<!-- PENDING CLEARANCE: … -->` in the source for Henrique.
5. **Cross-link practices** — `services` must list real `_services` slugs.
6. **Redirects** — if replacing a public slug, add a stub under `projects/` or a root page with `layout: redirect` and `redirect_to: /case-studies/<new>/`, `sitemap: false`.
7. **CTA** — case-study layout should end with `{% include cta.html %}`; do not invent a priced offer block.
8. **Disclaimer** — keep organizations disclaimer usage from the layout / `_data/organizations.yml` path; do not imply the anonymized story is an endorsement.

## Voice

First person or close first-person consulting voice is fine when body prose is used; structured fields are usually third-person concise. Technically precise, no hype adjectives, no “we disrupted.” Write as someone who has run the pager and the bill.

## Checklist before PR

- [ ] No employer/client names or unique public fingerprints
- [ ] Slug is generic; old URLs redirect if needed
- [ ] Front matter complete; YAML quoted where needed
- [ ] `services` slugs resolve
- [ ] Uncleared metrics marked or removed
- [ ] No prices anywhere on the page
- [ ] CTA remains book-a-call / shared `cta.html` pattern
- [ ] Card fields (`name`, `description`, `metrics`) still make sense on `/case-studies/` and homepage featured slots

## Common mistakes

| Mistake | Fix |
| --- | --- |
| Keeping a famous vendor tool name that *was* the engagement identity | Describe the capability (“incident management practice”) not the vendor |
| Linking to a company-specific framework site | Remove link; describe the lifecycle practice |
| Quantifying without clearance | Qualitative outcome + `PENDING CLEARANCE` comment |
| Renaming slug without redirect | Add `layout: redirect` stub |
| Copy-pasting employer narrative from founder page into the case study | Keep case study self-contained and anonymized; flag founder overlap separately |

## Red flags — stop and rewrite

- “While at [Company]…”
- Logo rows or “trusted by” naming
- Internal ticketing project keys, hostname patterns, or unique Slack channel names
- Prices, retainers, or package fees in outcome/CTA
- “As featured with [Vendor] partnership” framing that identifies the workplace
