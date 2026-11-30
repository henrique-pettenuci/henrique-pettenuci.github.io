---
layout: default
title: Glossary
description: Plain-language definitions for reliability, delivery, cloud cost and AI terms.
nav_order: 5
permalink: /glossary/
---

# Glossary

Plain-language definitions for the terms used across these resources. Terms are grouped by domain; use the links below to jump to a group.

- [Reliability and operations](#reliability-and-operations)
- [Delivery and IaC](#delivery-and-iac)
- [FinOps](#finops)
- [AI fundamentals](#ai-fundamentals)
- [AI agents and tooling](#ai-agents-and-tooling)

## Reliability and operations

### SRE

Site Reliability Engineering (SRE) is an engineering practice that treats reliability as a measurable, owned part of system design and operation. It combines service-level targets, error budgets, observability, incident response, and toil reduction so teams can ship changes sustainably. The aim is to make reliable operation a repeatable practice, not a heroic effort.

### SLA

A Service Level Agreement (SLA) is a commitment to a customer about the level of service they can expect, such as availability or response time. It is usually written in business terms and may define remedies when the commitment is missed.

### SLO

A Service Level Objective (SLO) is an internal target for how a service should behave, such as 99.9% successful requests over 30 days. It turns an SLA promise into a measurable engineering goal that helps teams prioritize work.

### SLI

A Service Level Indicator (SLI) is the metric used to measure the user-visible behavior of a service, such as request success rate or latency. Good SLIs reflect what users experience rather than how busy the infrastructure is. SLOs are targets set on SLIs.

### Error Budget

An error budget is the amount of unreliability a service can afford in a given period, derived from its SLO. For example, a 99.9% monthly SLO leaves roughly 43 minutes of allowed downtime. Teams use the remaining budget to balance new features against reliability work.

### Incident Management

Incident management is the coordinated process of detecting, responding to, and resolving unplanned service degradation or outages. It typically defines roles, communication paths, severity levels, and follow-up actions. The goal is to restore service quickly and learn from the event without blame.

### Observability

Observability is the ability to understand a system's internal state from its external outputs, mainly logs, metrics, and traces. Good observability lets teams answer new questions during an incident without deploying new instrumentation first. It is the foundation for meaningful SLIs, useful alerts, and faster diagnosis.

### Golden Signals

Golden Signals are four core metrics for monitoring a service: error rate, latency, traffic, and saturation. They provide a quick view of user-visible health before drilling into more specific metrics. They are a common starting point for choosing SLIs.

### Postmortem

A postmortem is a written review of an incident that records what happened, why it mattered, how it was resolved, and what will change next. A blameless postmortem focuses on system and process conditions rather than individual fault. Tracked follow-up actions turn the learning into reliability improvements.

### Runbook

A runbook is a short, actionable procedure for carrying out a routine operational task or responding to a known failure. It should include the trigger, steps, expected result, and escape path when something goes wrong. Runbooks make work repeatable and reduce dependence on one person's memory.

### Toil

Toil is repetitive, manual operational work that scales with system load but adds little lasting value, such as resetting stuck jobs or copying data between tools. Reducing toil is a core SRE concern because it consumes time that should go to engineering improvements. AI agents are useful here only when the task is scoped and the output remains reviewable.

### RTO

Recovery Time Objective (RTO) is the maximum acceptable time to restore a service after a disruption. It expresses how long a system may be unavailable before the impact becomes unacceptable. RTO is usually defined alongside RPO in service tier and disaster recovery policies.

### RPO

Recovery Point Objective (RPO) is the maximum acceptable amount of data loss measured in time. An RPO of 15 minutes means the service must be able to recover data no older than 15 minutes. It helps determine backup frequency, replication, and disaster recovery design.

## Delivery and IaC

### SDLC

The Software Development Life Cycle (SDLC) is the full path a change follows from idea and planning through code, build, test, release, and operation. Treating it as one system makes bottlenecks and handoffs visible instead of optimizing isolated stages. In this site's work, infrastructure changes are included in that same lifecycle.

### CI/CD

Continuous Integration and Continuous Delivery (CI/CD) is the practice of automatically building, testing, and preparing changes so they can be released safely and frequently. Continuous Integration merges work into a shared branch with automated checks; Continuous Delivery keeps the result ready for a controlled release. The goal is shorter feedback loops and lower-risk changes.

### DORA Metrics

DORA metrics are four measures of delivery performance: deployment frequency, lead time for changes, change failure rate, and time to restore service. They balance speed with stability, so a team cannot improve one by silently worsening the other. They are useful as a baseline for improvement, not as a scoreboard for comparing teams.

### Infrastructure as Code

Infrastructure as Code (IaC) is the practice of defining infrastructure in version-controlled files rather than changing it manually in consoles or dashboards. The same review, testing, and promotion paths used for application code can then apply to infrastructure changes. This makes environments more repeatable and rollbacks easier to reason about.

### GitOps

GitOps is an operating model where Git is the source of truth for desired system state and automation reconciles the running environment to it. Changes are proposed through pull requests, reviewed, and then applied by a controller rather than by direct cluster access. This gives teams an auditable path from change to deployment.

## FinOps

### FinOps

FinOps is the practice of bringing finance, engineering, and operations together to understand and steer cloud spend. It combines cost visibility, attribution, optimization, and regular review so teams can make trade-offs with evidence. The aim is not simply to spend less, but to get more value from each unit of spend.

### Cost Attribution

Cost attribution is the process of assigning cloud spend to the team, service, environment, or product that caused it. Tags, account structure, and usage data make the allocation trustworthy enough to act on. Without it, optimization reviews tend to debate whose cost is whose instead of changing the system.

## AI fundamentals

### LLM

A Large Language Model (LLM) is a neural network trained on large amounts of text to predict and generate language. It can summarize, translate, answer questions, and write code by recognizing patterns learned during training. Its outputs are probabilistic, so it can produce confident but incorrect answers.

### Temperature

Temperature is a setting that controls how random or predictable an LLM's output is. Low values favor the most likely next token and produce more consistent answers. Higher values allow more varied wording and ideas, which can help in brainstorming but hurt precision.

### Context

Context is all the information available to a model while producing a response, including instructions, conversation history, retrieved documents, and tool results. Anything outside that context is invisible to the model unless it is retrieved and added. Relevant, well-ordered context usually matters more than simply adding more text.

### Input Token

An input token is a unit of text the model reads from the prompt, such as a word fragment, word, or punctuation mark. Input tokens count toward the model's context window and are billed as input usage. They are generally cheaper than output tokens.

### Output Token

An output token is a unit of text the model generates as part of its response. Output tokens are produced sequentially and count toward response length and cost. They are generally more expensive than input tokens.

## AI agents and tooling

### Agent

An agent is an AI system that can pursue a task over multiple steps, using tools and context rather than only replying to a single prompt. It can inspect a system, decide a next action, call a tool, and continue until the task is done or a human is needed. In this site's work, agents are scoped to specific tasks with clear boundaries and review points.

### Harness

A harness is the layer around a model that manages prompts, state, tools, retries, guardrails, and sub-agent orchestration. It turns a raw LLM into a usable agent or application by handling everything outside the model's reasoning step. An IDE, a coding assistant, or a custom agent runtime can all be a harness.

### MCP

MCP (Model Context Protocol) is an open standard that connects AI applications to external tools and data through a common interface. Instead of writing a custom integration for every system, a team can expose an MCP server that clients consume consistently. This makes agent tooling easier to reuse and swap.

### Skills

A skill is a reusable package of instructions that teaches an agent how to perform a specific task consistently. It can include step-by-step guidance, examples, templates, scripts, or access to particular tools. Loading skills on demand keeps routine prompts smaller and makes agent behavior easier to repeat.

### Tool Calling

Tool calling is the mechanism that lets a model request a defined external action, such as querying an API, reading a file, or creating a ticket. The model produces a structured request and the harness executes it, then returns the result to the model. It is the bridge between a model's reasoning and systems it is allowed to touch.

### Agent Trace

An agent trace is a step-by-step record of the decisions, tools, and paths an agent followed during a run. It is used to debug failures, review behavior, and improve individual steps in the harness. Traces make agent work inspectable instead of treating the final answer as a black box.

### Human-in-the-Loop

Human-in-the-loop is a pattern where an agent pauses so a person can approve, reject, or provide input before it continues. It is commonly used for consequential actions such as creating incidents, changing infrastructure, or sending external messages. The goal is to keep a human accountable for high-risk decisions while letting the agent handle the preparatory work.
