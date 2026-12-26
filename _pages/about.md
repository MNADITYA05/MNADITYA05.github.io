---
layout: default
title: About
permalink: /
announcements:
  enabled: true
  scrollable: true
  limit:
---

<div class="post ab">
  <div class="ab-intro">
    <aside class="ab-side">
      <img class="ab-photo" src="{{ '/assets/img/prof_pic_1.jpg' | relative_url }}" alt="M N Aditya">
      <div class="ab-icons contact-icons">
        <a href="{{ site.data.socials.cv_pdf | relative_url }}" title="CV" aria-label="CV"><i class="ai ai-cv"></i></a>
        <a href="mailto:{{ site.data.socials.email }}" title="Email" aria-label="Email"><i class="fa-solid fa-envelope"></i></a>
        <a href="https://github.com/{{ site.data.socials.github_username }}" title="GitHub" aria-label="GitHub" target="_blank" rel="noopener"><i class="fa-brands fa-github"></i></a>
        <a href="https://www.linkedin.com/in/{{ site.data.socials.linkedin_username }}" title="LinkedIn" aria-label="LinkedIn" target="_blank" rel="noopener"><i class="fa-brands fa-linkedin"></i></a>
      </div>
    </aside>

    <div>
      <h1 class="ab-name">{{ site.first_name }} {{ site.last_name }}</h1>
      <p class="ab-sub">B.Tech ECE (Data Science) · <a href="https://www.srmist.edu.in/" target="_blank" rel="noopener">SRMIST Kattankulathur</a> · Chennai, India</p>

      <p>I'm a final-year student graduating in 2027. I work on <strong>efficient, trustworthy AI that can be deployed under real constraints</strong>.</p>

      <ul class="ab-themes">
        <li class="t-fed"><strong>Federated and edge learning</strong>: <a href="https://github.com/MNADITYA05/TinyFedPrompt" target="_blank" rel="noopener">TinyFedPrompt</a></li>
        <li class="t-med"><strong>Medical image analysis</strong>: <a href="https://github.com/MNADITYA05/DentoSeg-SSL-Self-Supervised-Dental-Panoramic-Segmentation" target="_blank" rel="noopener">DentoSeg-SSL</a>, <a href="https://ieeexplore.ieee.org/document/10959577" target="_blank" rel="noopener">laryngeal cancer detection</a></li>
        <li class="t-xai"><strong>Explainable AI</strong>: <a href="https://ieeexplore.ieee.org/document/11048291" target="_blank" rel="noopener">kidney stones</a>, <a href="https://ieeexplore.ieee.org/document/10932147" target="_blank" rel="noopener">malware analysis</a></li>
      </ul>

      <p>I also work on large language models (LLMs), retrieval-augmented generation (RAG) and agentic AI.</p>

      <p>I have interned in industry at Intel Unnati, SRM Technologies and Farmience AgroTech, and in research at IITs, NITs and IIIT Allahabad, with <strong><a href="{{ '/publications/' | relative_url }}">13 co-authored publications</a></strong>.</p>

      <div class="ab-callout"><strong>I'm looking for AI/ML internships now</strong>, including during my final semester, and full-time roles from 2027. I'm also open to research assistant, MS and PhD positions.</div>
    </div>

  </div>

  <h2>Selected work</h2>

  <div class="ab-work">
    <div class="ab-head">
      <h3>DentoSeg-SSL</h3>
      <a href="https://github.com/MNADITYA05/DentoSeg-SSL-Self-Supervised-Dental-Panoramic-Segmentation" target="_blank" rel="noopener">Code</a>
    </div>
    <div class="ab-tags"><span class="t-med">Medical imaging</span></div>
    <p>Self-supervised tooth segmentation in panoramic radiographs: <strong>90.75% Dice and 82.01% IoU</strong> with 598 labelled images.</p>
  </div>
  <div class="ab-work">
    <div class="ab-head">
      <h3>TinyFedPrompt</h3>
      <a href="https://github.com/MNADITYA05/TinyFedPrompt" target="_blank" rel="noopener">Code</a>
    </div>
    <div class="ab-tags"><span class="t-fed">Federated and edge</span><span class="t-med">Medical imaging</span></div>
    <p>Federated prompt tuning of BioMedCLIP, running on a Raspberry Pi 4B: <strong>AUC 0.9509</strong> on chest X-ray and <strong>0.9419</strong> on CT.</p>
  </div>
  <div class="ab-work">
    <div class="ab-head">
      <h3>SMT-UPerNet</h3>
      <a href="https://drive.google.com/file/d/1TY4PcdemMW3GE7bz32aDjEAVM1_7XV8X/view?usp=sharing" target="_blank" rel="noopener">Paper</a>
    </div>
    <div class="ab-tags"><span class="t-med">Medical imaging</span><span class="t-xai">Explainable AI</span></div>
    <p>Explainable liver tumour segmentation on LiTS17: <strong>89.00% Dice and 80.20% IoU</strong>.</p>
  </div>

  <h2>News</h2>
  {% include news.liquid limit=true %}

  <div class="ab-contact">
    <strong>Want to know more? <span>Get in touch.</span></strong>
    <div>
      <a href="https://scholar.google.com/citations?user={{ site.data.socials.scholar_userid }}" target="_blank" rel="noopener"><i class="ai ai-google-scholar"></i> Google Scholar</a>
      <a href="https://github.com/{{ site.data.socials.github_username }}" target="_blank" rel="noopener"><i class="fa-brands fa-github"></i> GitHub</a>
      <a href="https://orcid.org/{{ site.data.socials.orcid_id }}" target="_blank" rel="noopener"><i class="ai ai-orcid"></i> ORCID</a>
      <a href="https://www.researchgate.net/profile/M-N-Aditya-2" target="_blank" rel="noopener"><i class="ai ai-researchgate"></i> ResearchGate</a>
    </div>
    <p class="ab-who">
      <strong>{{ site.first_name }} {{ site.last_name }}</strong>
      <a href="mailto:{{ site.data.socials.email }}">{{ site.data.socials.email }}</a>
    </p>
  </div>
</div>

<style>
  .ab-intro { display: grid; grid-template-columns: 220px minmax(0, 1fr); gap: 2.5rem; align-items: start; }
  .ab-photo { display: block; width: 100%; aspect-ratio: 1; object-fit: cover; border-radius: 8px; }
  .ab-icons { margin-top: 1rem; text-align: center; font-size: 1.5rem; }
  .ab-icons a { margin: 0 0.3rem; }
  .ab-name { margin-top: 0; }
  .ab-sub { opacity: 0.75; }
  .ab-callout { border-left: 3px solid var(--global-theme-color); border-radius: 0 8px 8px 0; background: var(--global-card-bg-color); padding: 0.9rem 1.1rem; }
  /* One colour per research theme. Links keep the site's own colour. */
  .ab .t-fed { --theme: #9a5b00; }
  .ab .t-med { --theme: #b4334a; }
  .ab .t-xai { --theme: #6b46c1; }
  html[data-theme="dark"] .ab .t-fed { --theme: #e5a45c; }
  html[data-theme="dark"] .ab .t-med { --theme: #e8788a; }
  html[data-theme="dark"] .ab .t-xai { --theme: #b794f4; }
  .ab-themes li::marker { color: var(--theme); font-size: 1.3em; }
  .ab-tags { display: flex; flex-wrap: wrap; gap: 0.25rem 1rem; margin-bottom: 0.4rem; font-size: 0.85rem; }
  .ab-tags span { color: var(--theme); }
  .ab-tags span::before { content: "\25CF"; margin-right: 0.35rem; }
  .ab h2 { margin: 2.5rem 0 0.5rem; }
  .ab-work { border-top: 1px solid var(--global-divider-color); padding: 1rem 0; }
  .ab-work h3 { font-size: 1.15rem; margin: 0 0 0.35rem; }
  .ab-head { display: flex; justify-content: space-between; align-items: baseline; gap: 1rem; }
  .ab-work p { margin: 0 0 0.35rem; }
  /* Full-width darker band that sets the contact section apart. */
  .ab-contact { --ab-band: #f0eee8; display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 1rem; margin-top: 3rem; padding: 2.5rem 0; background: var(--ab-band); box-shadow: 0 0 0 100vmax var(--ab-band); clip-path: inset(0 -100vmax); }
  html[data-theme="dark"] .ab-contact { --ab-band: #0e0e0c; }
  .ab-contact > strong { font-size: 1.8rem; font-weight: 700; }
  .ab-contact > strong span { opacity: 0.55; }
  .ab-contact > div { flex: 0 1 20rem; justify-content: flex-end; display: flex; flex-wrap: wrap; gap: 0.5rem; }
  .ab-contact > div a { border: 1px solid var(--global-divider-color); border-radius: 999px; padding: 0.35rem 1rem; }
  .ab-who { flex-basis: 100%; margin: 1.25rem 0 0; padding-top: 1.75rem; border-top: 1px solid var(--global-divider-color); }
  .ab-who strong { display: block; font-weight: 700; font-size: 1.35rem; margin-bottom: 0.35rem; }
  .ab-who a { text-decoration: underline; color: inherit; }
  @media (min-width: 992px) {
    /* Wider than the text above, so the heading sits further left and the four links fit on one line. */
    .ab-contact { margin-left: calc(50% - min(1180px, 100vw - 4rem) / 2); margin-right: calc(50% - min(1180px, 100vw - 4rem) / 2); }
    .ab-contact > div { flex: 0 0 auto; flex-wrap: nowrap; }
  }
  /* The band ends the page, so drop the space under it. */
  body.sticky-bottom-footer { padding-bottom: 0; margin-bottom: 0; }
  /* Fixed height, so older updates scroll. */
  .news .table-responsive { max-height: 10rem !important; overflow-y: auto; }
  /* Divider lines between updates. box-shadow, because the theme forces table borders off. */
  .news tr + tr > * { box-shadow: inset 0 1px 0 var(--global-divider-color); }
  @media (max-width: 700px) {
    .ab-intro { grid-template-columns: 1fr; gap: 1.25rem; }
    .ab-side { width: 100%; max-width: 240px; margin: 0 auto; }
    .ab-contact > div { justify-content: flex-start; }
  }
</style>

<script>
  document.addEventListener("DOMContentLoaded", function () {
    var photos = [
      "{{ '/assets/img/prof_pic_1.jpg' | relative_url }}",
      "{{ '/assets/img/prof_pic_2.png' | relative_url }}"
    ];
    var chosen = photos[Math.floor(Math.random() * photos.length)];
    var img = document.querySelector(".ab-photo");
    if (img) { img.src = chosen; }
  });
</script>
