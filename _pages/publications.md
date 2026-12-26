---
layout: page
permalink: /publications/
title: Publications
description: ""
nav: true
nav_order: 2
---

<!-- _pages/publications.md -->

<!-- Bibsearch Feature -->

{% include bib_search.liquid %}

<style>
  /* Same look as the search boxes on Projects and CV. */
  #bibsearch.bibsearch-form-input {
    width: 100%;
    max-width: none;
    padding: 0.5rem 0.75rem;
    margin: 0.5rem 0;
    background: transparent;
    color: var(--global-text-color);
    border: 1px solid var(--global-divider-color);
    border-radius: 8px;
  }
</style>

<script>
  document.addEventListener("DOMContentLoaded", function () {
    var box = document.getElementById("bibsearch");
    if (!box) return;
    box.placeholder = "Search publications";
    box.setAttribute("aria-label", "Search publications");
  });
</script>

<div class="publications">

{% bibliography %}

</div>

<style>
  /* One colour per publication type: journal, conference, book chapter. */
  .publications abbr.badge[data-type="J"] { background-color: #1d4ed8 !important; color: #fff !important; }
  .publications abbr.badge[data-type="C"] { background-color: #15803d !important; color: #fff !important; }
  .publications abbr.badge[data-type="BC"] { background-color: #a21c87 !important; color: #fff !important; }
  html[data-theme="dark"] .publications abbr.badge[data-type="J"] { background-color: #6ea8fe !important; color: #111 !important; }
  html[data-theme="dark"] .publications abbr.badge[data-type="C"] { background-color: #4cc38a !important; color: #111 !important; }
  html[data-theme="dark"] .publications abbr.badge[data-type="BC"] { background-color: #ec7fd0 !important; color: #111 !important; }
</style>

<script>
  document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll(".publications abbr.badge").forEach(function (badge) {
      badge.dataset.type = badge.textContent.trim();
    });
  });
</script>
