---
layout: default
title: Cost attribution starter
description: "How to make multi-account AWS spend attributable enough to run a useful FinOps review."
parent: Guides
nav_order: 1
permalink: /guides/cost-attribution-starter/
---

# Cost attribution starter for multi-account AWS

When the bill grows and nobody trusts the numbers, optimization meetings turn into ownership debates. Attribution does not need to be perfect before you act. It needs to be good enough that engineering and finance argue about the same rows.

This guide is for eng leads and CTOs in fintech or other regulated environments running more than one AWS account. It is the cost half of what I usually unpack in a Cloud Cost & Reliability Assessment.

## What “good enough” looks like

You can answer, for last month:

1. Which **accounts** drove spend, and what each account is for
2. Which **services** dominate inside the noisy accounts
3. Which **teams or products** own the top drivers — even if a few rows stay “unallocated”
4. Whether **backup / DR** and shared platform costs are visible as their own stories

If you cannot answer those, rightsizing tickets will bounce between teams.

## A practical sequence

### 1. Name the account map

Write a one-page inventory: account → purpose → environment → primary owner. You do not need a full organization redesign on day one. You do need to stop treating the management account or a shared tooling account as “nobody’s problem.”

Separate security/log archive, shared network or CI, workload environments, and any higher-isolation workloads (for example cardholder or similarly constrained data) at least as labels on that map. Labels beat tribal knowledge.

### 2. Pick a small tag contract

Mandatory tags fail when the list is a novel. Start with three to five keys that finance and eng both care about, for example:

| Tag | Purpose |
| --- | --- |
| `product` or `service` | Maps spend to a user-facing capability |
| `team` or `owner` | Maps spend to a human inbox |
| `environment` | Separates prod from everything else |
| `cost-center` (optional) | Only if finance already uses one |

Enforce new resources through IaC and policy where you can. Backfill the top spenders before you chase long-tail leftovers.

### 3. Build a monthly cut, not a perfect model

For each of the last three months, export or dashboard:

- Top accounts by spend
- Top services inside each of those accounts
- Top untagged or unallocated share
- One line for backup / DR related spend if it is material

Treat the unallocated share as a first-class metric. Shrinking it is often higher leverage than another Spot experiment.

### 4. Attach reliability context before you cut

Cost work that ignores recovery objectives creates silent risk. Before proposing storage-class changes, retention cuts, or multi-region backup changes, write down:

- RTO and RPO for the data stores in play (even if approximate)
- What last month’s backup and replication spend bought you
- Which changes are reversible in a week vs. hard to undo

The Assessment often finds that “waste” is mixed with unpaid insurance. Separate them on purpose.

### 5. Run a short review cadence

A working FinOps review is boring and repeatable:

1. What changed in the bill since last time
2. Top three drivers and owners
3. Decisions taken (or deferred) with a named follow-up
4. Tag / allocation debt still open

Ninety minutes with the right owners beats a quarterly slide deck nobody updates.

## Common failure modes

- **Tag theater** — hundreds of keys, none trusted
- **Account sprawl without owners** — shared accounts with no pager and no budget
- **Optimizing before attributing** — savings that reappear as someone else’s spike
- **Cutting backup blindly** — lower invoice, weaker recovery, no recorded RTO/RPO trade-off
- **Finance-only reviews** — eng never sees unit economics that would change design

## What I look for in an assessment

When someone emails me about cloud cost, I am usually checking whether attribution is strong enough to support decisions, whether reliability constraints are explicit, and whether there is a cadence that will survive the next billing surprise. Bring whatever account map and exports you have; gaps are data.

Email [henrique@pettenuci.com](mailto:henrique@pettenuci.com?subject=Cloud%20Cost%20%26%20Reliability%20Assessment) to scope a Cloud Cost & Reliability Assessment, or start with the [assessment prep checklist]({{ '/checklists/assessment-prep/' | relative_url }}).

More [guides]({{ '/guides/' | relative_url }}) · [resources home]({{ '/' | relative_url }}).
