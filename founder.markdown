---
layout: page
title: Henrique Pettenuci
permalink: /about/founder/
description: Henrique Pettenuci, founder of Pettenuci Consulting — a career close to platforms, reliability and delivery.
structured_data: person
---

<div class="about-profile">
  <div class="about-photo">
    <img src="{{ '/assets/img/about.jpg' | relative_url }}" alt="Henrique Pettenuci">
  </div>
  <div class="about-text" markdown="1">
I'm **Henrique Pettenuci**, founder of Pettenuci Consulting. I've spent my career close to systems that have to keep running, and I'm most interested in how organizations build and operate their technology.

I started in IT support and software development, then spent years running systems where downtime was expensive: payment-system message queues, ATM software, ERP and network servers, and later a large warehouse management platform in production. That work taught me how systems behave once people depend on them: monitoring, backups, fixes under pressure, and teaching customers' IT teams to run what we installed.

Cloud was the next step. I helped migrate legacy applications to AWS, moved infrastructure into code and version control, and sat on the technology board that set architectural standards. I then moved into a DevOps role focused on CI/CD, delivery metrics and shared engineering practices.

Over time I moved from hands-on engineering to tech lead, and then to managing a DevOps and SRE team. The work changed from building systems to building the conditions around them. That meant creating an incident-management practice and an SRE team, defining an infrastructure-as-code lifecycle so changes are repeatable, leading a zero-downtime Kubernetes migration, and helping the team use AI in its daily work.

What ties it together is that technology decisions are also organizational decisions: how teams are structured, how incidents become learning, and how reliability, cost and delivery speed are balanced. That is the intersection Pettenuci Consulting works in, and the one I write about here.
  </div>
</div>

<section class="section-block" aria-labelledby="founder-focus-title">
  <span class="section-label">01 / Focus</span>
  <h2 class="section-title" id="founder-focus-title">Areas I work in</h2>
  <div class="focus-grid">
    <article class="focus-card">
      <h3><a href="{{ '/services/platform-cloud/' | relative_url }}">Platform &amp; Cloud</a></h3>
      <p>Kubernetes, GitOps, service mesh and cloud foundations.</p>
    </article>
    <article class="focus-card">
      <h3><a href="{{ '/services/sre-reliability/' | relative_url }}">SRE &amp; Reliability</a></h3>
      <p>Incident management, SLOs, observability and postmortems.</p>
    </article>
    <article class="focus-card">
      <h3><a href="{{ '/services/sdlc-infrastructure-as-code/' | relative_url }}">SDLC &amp; Infrastructure as Code</a></h3>
      <p>CI/CD, release strategy, IaC lifecycle and delivery metrics.</p>
    </article>
    <article class="focus-card">
      <h3><a href="{{ '/services/finops-ai/' | relative_url }}">FinOps &amp; AI</a></h3>
      <p>Cloud cost attribution, reviews and scoped AI agents for toil.</p>
    </article>
  </div>
</section>

<section class="section-block" aria-labelledby="founder-scope-title">
  <span class="section-label">02 / Scope and impact</span>
  <h2 class="section-title" id="founder-scope-title">Scope, decisions, complexity and impact</h2>
  <div class="founder-narrative" markdown="1">
This page focuses on scope, decisions, complexity and impact rather than lists of responsibilities and technologies. For a traditional chronological history, see the [full curriculum]({{ '/about/curriculum/' | relative_url }}).

## Current role: DevOps & SRE Manager

**Since 2021**

**Scope.** I lead the DevOps and SRE function: planning and priorities, alignment between engineering and business teams, high-level technical reviews, and mentoring the people on the team.

**Decisions.** What the team builds, what it standardizes and how its roadmap supports broader business objectives.

### Selected work

#### Building an incident-management practice and an SRE team

- **Scope:** built the process and the team from scratch and rolled it out across the technical teams over several months.
- **Decisions:** selected the incident tool, defined technical patterns and automation, and set the SRE team's mission and vision.
- **Complexity:** adoption had to happen across many teams, so training and knowledge transfer mattered as much as the tooling.
- **Impact:** a common process for incidents, and consistent postmortems and follow-up actions for major incidents.

#### An infrastructure-as-code lifecycle

- **Scope:** a framework that lets teams operate infrastructure as code through a clear development lifecycle, reused across many Terraform modules.
- **Decisions:** explored tooling and defined shared terminology so teams could talk about infrastructure changes the same way.
- **Complexity:** making a repeatable process fit many modules and teams without slowing delivery.
- **Impact:** automated drift detection, versioning and releases, hands-off operation of critical production components, and an easier path to roll out security and compliance improvements.

#### A zero-downtime Kubernetes migration

- **Scope:** coordinated and helped implement the move of cluster management from eksctl to Terraform, with Argo CD and a structured GitOps repository.
- **Decisions:** how to change cluster management without interrupting services.
- **Complexity:** zero downtime was a hard requirement.
- **Impact:** a migration with no downtime, better observability, faster node startup, right-sized components and a more predictable way to roll out Kubernetes changes.

#### AI-assisted engineering workflows

- **Scope:** led the team's adoption of AI in how it works day to day.
- **Decisions:** where AI helps most: ticket refinement, documentation of changes and pull request review, including scaffolding agents.
- **Impact:** faster feedback and review cycles, and less review effort.

## Earlier roles

- **Staff DevOps Engineer and tech lead:** made technical decisions on projects, guided other DevOps engineers, negotiated schedules with other teams and planned the roadmap for CI/CD tooling and application environments.
- **DevOps Engineer:** built CI/CD pipelines and automation, worked with software architects on practices and development processes, and helped collect delivery metrics such as MTTR and change failure rate.
- **Tech Lead and Cloud Engineer:** ran infrastructure on AWS, helped migrate legacy applications to the cloud, kept infrastructure as code under version control and took part in the technology board that set architectural standards.
- **Support and development roles (2009–2019):** administered a large warehouse management platform, supported development and operations teams, and worked on payment-system queues, ATM software and ERP and network servers.
  </div>
</section>

<section class="section-block" aria-labelledby="founder-elsewhere-title">
  <span class="section-label">03 / Elsewhere</span>
  <h2 class="section-title" id="founder-elsewhere-title">Find me</h2>
  <ul class="footer-channels">
    <li><a href="mailto:{{ site.author.email }}">{{ site.author.email }}</a></li>
    <li><a href="https://www.linkedin.com/in/{{ site.linkedin_username }}">LinkedIn</a></li>
    <li><a href="https://x.com/{{ site.twitter.username }}">X / Twitter</a></li>
    <li><a href="https://github.com/{{ site.github_username }}">GitHub</a></li>
    <li><a href="{{ site.feed.path | default: 'feed.xml' | absolute_url }}">RSS feed</a></li>
  </ul>
</section>

{% include cta.html %}
