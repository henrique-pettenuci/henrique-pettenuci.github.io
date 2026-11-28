---
layout: page
title: Practices
permalink: /services/
description: Four connected practices — platform and cloud, reliability, delivery and cloud cost — for teams that need changes to be safer, faster and easier to sustain.
---

<p class="page-intro">We work across four connected practices. Most engagements start with one symptom and end up touching two or three of them: the platform teams build on, the reliability of what runs there, the path changes take to production, and what those changes cost.</p>

<section class="section-block" aria-labelledby="practices-index-title">
  <div class="section-header">
    <div>
      <span class="section-label">01 / Practices</span>
      <h2 class="section-title" id="practices-index-title">Where we can help</h2>
    </div>
  </div>
  <div class="service-index">
    {%- assign ordered_services = site.services | sort: "nav_order" -%}
    {%- for service in ordered_services -%}
      <a class="service-row" href="{{ service.url | relative_url }}">
        <span class="service-row-index">{{ forloop.index | prepend: '0' }}</span>
        <span class="service-row-copy">
          <strong>{{ service.name }}</strong>
          <span class="service-row-summary">{{ service.short_description }}</span>
        </span>
        <span class="service-row-arrow" aria-hidden="true">→</span>
      </a>
    {%- endfor -%}
  </div>
</section>

<section class="section-block" aria-labelledby="practices-boundary-title">
  <span class="section-label">02 / Engagements</span>
  <h2 class="section-title" id="practices-boundary-title">Three ways to work together</h2>
  <ul class="chip-list">
    <li class="chip">Advisory retainer</li>
    <li class="chip">Scoped delivery project</li>
    <li class="chip">Embedded leadership</li>
  </ul>
  <p class="service-boundary">No 24×7 coverage or guaranteed response time is presumed; scope and SLAs are agreed up front.</p>
</section>

{% include cta.html %}
