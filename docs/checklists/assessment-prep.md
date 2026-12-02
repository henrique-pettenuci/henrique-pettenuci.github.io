---
layout: default
title: Assessment prep
description: "What to gather before a Cloud Cost & Reliability Assessment conversation."
parent: Checklists
nav_order: 1
permalink: /checklists/assessment-prep/
---

# Cloud Cost & Reliability Assessment prep

Use this checklist before emailing about a Cloud Cost & Reliability Assessment. You do not need every box checked. A clear picture of what you have — and what you do not — is enough to scope a useful first conversation.

## Context

- [ ] One or two user journeys that matter most (for example checkout, payout, login)
- [ ] Who owns platform, reliability, delivery and cloud spend today
- [ ] Regulatory or compliance constraints that limit change (payments, data residency, change windows)
- [ ] What “better” means in the next quarter: spend clarity, fewer pages, safer deploys, or something else

## Cost

- [ ] Last 3–6 months of cloud bills (or cost explorer exports) by account
- [ ] Top services by spend, even if ownership is fuzzy
- [ ] Tagging or allocation rules in use — and where they break
- [ ] Commitments already in place (for example Savings Plans or reserved capacity), with owners
- [ ] Non-prod shutdown, rightsizing or storage-class work already tried
- [ ] Backup and disaster-recovery costs called out separately, with RTO/RPO targets if they exist

## Reliability

- [ ] Any written SLOs, SLAs or error budgets — or an honest “we do not have these yet”
- [ ] How incidents are declared, who is on call, and where updates go
- [ ] Alert sources that page people most often (false positives welcome as data)
- [ ] Recent postmortems with open follow-ups
- [ ] Observability coverage for the critical journeys (metrics, logs, traces — note gaps)

## Delivery and change risk

- [ ] How infrastructure and platform changes reach production (tickets, pipelines, GitOps, click-ops)
- [ ] Rollback story for the last painful change
- [ ] Environments that are supposed to validate production behaviour — and whether they actually can

## After you gather what you can

Email [henrique@pettenuci.com](mailto:henrique@pettenuci.com?subject=Cloud%20Cost%20%26%20Reliability%20Assessment) with a short note: the journeys that matter, the loudest cost or reliability symptom, and which items above are missing. Incomplete answers are useful; they are often the assessment.

Browse more [checklists]({{ '/checklists/' | relative_url }}), or return to [resources]({{ '/' | relative_url }}).
