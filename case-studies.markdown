---
layout: page
title: Case studies
permalink: /case-studies/
description: Selected work in platform and cloud, reliability, delivery and cloud cost — written as problem, approach and outcome.
---

<p class="page-intro">These are examples of work experience, not a list of current clients. Each one describes the situation, what was done, and what changed.</p>

<section class="section-block" aria-labelledby="case-studies-index-title">
  <div class="section-header">
    <div>
      <span class="section-label">01 / Proof</span>
      <h2 class="section-title" id="case-studies-index-title">Selected case studies</h2>
    </div>
  </div>
  <div class="case-study-grid">
    {%- assign projects = site.projects | sort: "name" -%}
    {%- for project in projects -%}
      {%- include case-study-card.html project=project -%}
    {%- endfor -%}
  </div>
</section>

<p class="org-disclaimer case-study-disclaimer">{{ site.data.organizations.disclaimer | escape }}</p>

{% include cta.html %}
