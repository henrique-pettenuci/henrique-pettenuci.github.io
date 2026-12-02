---
layout: default
title: SLO worksheet
description: "A practical worksheet to define one service SLO, its SLIs and an error budget policy."
parent: Templates
nav_order: 1
permalink: /templates/slo-error-budget-worksheet/
---

# SLO and error-budget worksheet

Copy this into your wiki or doc tool and fill one worksheet per critical user journey. Start with a single Tier-1 path. Perfect mathematics later; a shared definition now beats another quarter of infra-only alerts.

## 1. Service and journey

| Field | Your answer |
| --- | --- |
| Service or product area | |
| User journey (one sentence) | |
| Why this journey is Tier-1 | |
| Product / eng owners | |
| Environments in scope | |

## 2. SLI candidates

Prefer symptoms users feel. Golden signals are a starting set, not a checklist to implement blindly.

| Candidate SLI | How measured | Window | Good enough? (y/n) |
| --- | --- | --- | --- |
| Availability / success rate | | | |
| Latency (choose a percentile) | | | |
| Freshness / correctness (if relevant) | | | |
| Other | | | |

**Pick at most two SLIs** for the first SLO. Note what you are deliberately not measuring yet.

## 3. SLO target

| Field | Your answer |
| --- | --- |
| SLI chosen | |
| Target (for example 99.9% successful requests) | |
| Compliance window (for example 28 or 30 days) | |
| How the SLI is calculated (include filters and exclusions) | |
| Known measurement gaps | |

Rough error budget for a 30-day window at 99.9% availability is on the order of **43 minutes** of equivalent unreliability. Adjust the story to your actual SLI definition; do not cargo-cult the number.

## 4. Alerting intent

| Question | Your answer |
| --- | --- |
| What burn rate or symptom should page a human? | |
| What stays as ticket / daytime only? | |
| Who is notified, and through which path? | |
| Which dashboards must open in the first five minutes? | |

## 5. Error-budget policy

Write the policy in language a product manager can accept.

| Budget state | What we do |
| --- | --- |
| Healthy (plenty of budget) | |
| Caution (burning faster than expected) | |
| Exhausted | |

Examples of policy levers: freeze non-essential releases, prioritize reliability backlog, require extra review on risky changes, schedule a focused reliability review. Prefer explicit levers over vague “be careful.”

## 6. Review cadence

| Field | Your answer |
| --- | --- |
| Who reviews the SLO | |
| How often | |
| Where the decision is recorded | |
| Next revision date | |

## Using this in an assessment

If you can fill sections 1–3 honestly — including blanks — you already have most of what a Cloud Cost & Reliability Assessment needs on the reliability side. Email [henrique@pettenuci.com](mailto:henrique@pettenuci.com?subject=Cloud%20Cost%20%26%20Reliability%20Assessment) with the worksheet (redact anything sensitive) if you want a second pair of eyes on targets and alert design.

More [templates]({{ '/templates/' | relative_url }}) · [resources home]({{ '/' | relative_url }}).
