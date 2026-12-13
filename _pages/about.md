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
    <p>📍 Chennai, India</p>

selected_papers: true
social: true

announcements:
  enabled: false

latest_posts:
  enabled: false
---

I'm a final-year ECE (Data Science) student at **SRMIST Kattankulathur**, graduating in 2027. I work on **large language models (LLMs)**, **retrieval-augmented generation (RAG)** and **agentic AI**, as well as **federated learning**, **medical image analysis** and **explainable AI (XAI)**, with a focus on systems that are efficient and trustworthy enough to deploy.

My industry experience includes internships at **Farmience AgroTech**, **SRM Technologies** and **Intel's Unnati programme**. I have also co-authored **13 publications** and interned at **IEEE EMBS SBC, IIT Kharagpur**, **IIT Jammu**, **NIT Trichy**, **NIT Kurukshetra** and **IIIT Allahabad**.

**I'm looking for AI/ML internships now, including during my final semester, and full-time roles from 2027. I'm also open to research assistant, MS and PhD positions.**

**Interests:** LLMs · RAG · Agentic AI · Federated Learning · Medical Image Analysis · Explainable AI · Self-Supervised Learning · TinyML

<style>
  /* The theme writes "selected publications" in lowercase. */
  h2:has(> a[href$="/publications/"])::first-letter {
    text-transform: uppercase;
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
