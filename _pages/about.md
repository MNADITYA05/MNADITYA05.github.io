---
layout: about
title: About
permalink: /
subtitle: >
  B.Tech ECE (Data Science) · <a href="https://www.srmist.edu.in/" target="_blank">SRMIST Kattankulathur</a> · Chennai, India

profile:
  align: right
  image: prof_pic_1.jpg
  image_circular: false
  more_info: >
    <p>📧 mnaditya05@gmail.com</p>

selected_papers: false
social: true

announcements:
  enabled: true
  scrollable: true
  limit:

latest_posts:
  enabled: false
---

I'm a final-year student graduating in 2027. I work on large language models (LLMs), retrieval-augmented generation (RAG) and agentic AI, as well as federated learning, medical image analysis and explainable AI (XAI), with a focus on systems that are efficient and trustworthy enough to deploy.

I have interned in industry at Intel Unnati, SRM Technologies and Farmience AgroTech, and in research at IITs, NITs and IIIT Allahabad, with **13 co-authored publications**.

**I'm looking for AI/ML internships now**, including during my final semester, and full-time roles from 2027. I'm also open to research assistant, MS and PhD positions.

**Interests:** LLMs · RAG · Agentic AI · Federated Learning · Medical Image Analysis · Explainable AI · Self-Supervised Learning · TinyML

<style>
  /* The theme writes "news" in lowercase and links it to a page that does not exist. */
  h2:has(> a[href$="/news/"])::first-letter {
    text-transform: uppercase;
  }
  h2 > a[href$="/news/"] {
    pointer-events: none;
  }
  /* Fixed height, so older updates scroll. */
  .news .table-responsive {
    max-height: 10rem !important;
    overflow-y: auto;
  }
  /* Divider lines between updates. */
  .news tr + tr > * {
    /* box-shadow, because the theme forces table borders off */
    box-shadow: inset 0 1px 0 var(--global-divider-color);
  }
</style>

<script>
  document.addEventListener("DOMContentLoaded", function () {
    var photos = [
      "{{ '/assets/img/prof_pic_1.jpg' | relative_url }}",
      "{{ '/assets/img/prof_pic_2.png' | relative_url }}"
    ];
    var chosen = photos[Math.floor(Math.random() * photos.length)];
    var img = document.querySelector(".profile img");
    if (img) { img.src = chosen; }
  });
</script>
