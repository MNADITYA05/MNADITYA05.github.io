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
