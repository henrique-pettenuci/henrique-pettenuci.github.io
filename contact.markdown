---
layout: page
title: Contact
permalink: /contact/
description: Book a 30-min intro call to scope a Cloud Cost & Reliability Assessment, or reach out by email or LinkedIn.
---

<p class="page-intro">Book a 30-min intro call to scope a fixed-price {{ site.booking_offer | default: "Cloud Cost & Reliability Assessment" }}, or tell us the situation by email or LinkedIn.</p>

<section class="section-block" aria-labelledby="contact-book-title">
  <span class="section-label">01 / Book a call</span>
  <h2 class="section-title" id="contact-book-title">Start with a 30-min intro</h2>
  <p>A short call is enough to describe what is happening, what you need to change and what constraints you are working within. From there we can agree whether an assessment, advisory retainer, scoped delivery project or embedded leadership fits.</p>
  <p class="service-boundary">No 24×7 coverage or guaranteed response time is presumed; scope and SLAs are agreed up front.</p>
  <p class="hero-actions contact-book-actions">
    <a class="button button-primary" href="{{ site.booking_url }}"{% if site.booking_url contains '://' %} rel="noopener noreferrer" target="_blank"{% endif %}>{{ site.booking_cta_label | default: "Book a 30-min intro call" }}</a>
  </p>
</section>

<section class="section-block" aria-labelledby="contact-channels-title">
  <span class="section-label">02 / Other channels</span>
  <h2 class="section-title" id="contact-channels-title">Email and LinkedIn</h2>
  <ul class="footer-channels contact-channels">
    <li>Email — <a href="mailto:{{ site.author.email }}">{{ site.author.email }}</a></li>
    <li>LinkedIn — <a href="https://www.linkedin.com/in/{{ site.linkedin_username }}">hpettenuci</a></li>
    <li>GitHub — <a href="https://github.com/{{ site.github_username }}">{{ site.github_username }}</a></li>
    <li>RSS feed — <a href="{{ site.feed.path | default: 'feed.xml' | absolute_url }}">Insights feed</a></li>
  </ul>
</section>

<section class="section-block" aria-labelledby="contact-practices-title">
  <span class="section-label">03 / Context</span>
  <h2 class="section-title" id="contact-practices-title">Not sure where it fits?</h2>
  <p>Read the <a href="{{ '/services/' | relative_url }}">practice index</a> for the four areas we work in, or look at <a href="{{ '/case-studies/' | relative_url }}">case studies</a> for examples of problem, approach and outcome.</p>
</section>
