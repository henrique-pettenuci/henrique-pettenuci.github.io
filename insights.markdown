---
layout: page
title: Insights
permalink: /insights/
description: Practical writing on platform engineering, reliability, delivery and cloud cost from Pettenuci Consulting.
---

<p class="page-intro">Notes from the work: Kubernetes behaviour, observability, incident learning and the practices that make delivery repeatable. Each post is linked to the practice it belongs to.</p>

{%- assign date_format = site.minima.date_format | default: "%b %-d, %Y" -%}
{%- for category in site.categories -%}
  {%- assign category_name = category[0] -%}
  <section class="insights-group" aria-labelledby="insights-{{ category_name | slugify }}">
    <div class="section-header">
      <div>
        <span class="section-label">Topic</span>
        <h2 class="section-title" id="insights-{{ category_name | slugify }}">{% if category_name == 'sre' %}SRE{% else %}{{ category_name | capitalize }}{% endif %}</h2>
      </div>
    </div>
    <ul class="post-list">
      {%- for post in category[1] -%}
        <li class="post-card">
          <span class="post-list-meta">{{ post.date | date: date_format }}</span>
          <h3>
            <a class="post-link" href="{{ post.url | relative_url }}">{{ post.title | escape }}</a>
          </h3>
          {%- if post.excerpt -%}
            <p>{{ post.excerpt | strip_html | truncate: 180 }}</p>
          {%- endif -%}
          {%- if post.service -%}
            {%- assign post_service = site.services | where: "slug", post.service | first -%}
            <p class="post-service">
              Practice: <a href="{{ '/services/' | relative_url }}{{ post.service }}/">{{ post_service.name | default: post.service }}</a>
            </p>
          {%- endif -%}
        </li>
      {%- endfor -%}
    </ul>
  </section>
{%- endfor -%}

{% include cta.html %}
