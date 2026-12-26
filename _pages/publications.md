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

<style>
  /* "Jump to year" list: beside the page on wide screens, a row above the list on narrow ones. */
  .year-nav { display: flex; flex-wrap: wrap; align-items: center; gap: 0.25rem 0.5rem; margin: 0.75rem 0; font-size: 0.95rem; }
  .year-nav strong { margin-right: 0.5rem; }
  .year-nav a { color: var(--global-text-color); opacity: 0.55; padding: 0.3rem 0.75rem; border-bottom: 2px solid transparent; text-decoration: none; }
  .year-nav a:hover, .year-nav a:focus-visible { opacity: 1; text-decoration: none; }
  .year-nav a[aria-current="true"] { opacity: 1; font-weight: 700; border-color: var(--global-theme-color); }
  .publications h2.bibliography { scroll-margin-top: 5rem; }
  @media (min-width: 1220px) {
    .year-nav { position: fixed; top: 8rem; left: calc(50% - 465px - 130px); width: 115px; flex-direction: column; align-items: stretch; gap: 0; margin: 0; }
    .year-nav strong { margin: 0 0 0.5rem; }
    .year-nav a { border-bottom: 0; border-left: 3px solid var(--global-divider-color); }
  }
</style>

<script>
  document.addEventListener("DOMContentLoaded", function () {
    var list = document.querySelector(".publications");
    var headings = Array.prototype.slice.call(document.querySelectorAll(".publications h2.bibliography"));
    if (!list || headings.length < 2) return;
    var nav = document.createElement("nav");
    nav.className = "year-nav";
    nav.setAttribute("aria-label", "Jump to year");
    nav.appendChild(document.createElement("strong")).textContent = "Jump to year";
    var chosen = null; // the year last clicked, kept until the visitor scrolls by hand
    var links = headings.map(function (heading) {
      var year = heading.textContent.trim();
      heading.id = "year-" + year;
      var link = nav.appendChild(document.createElement("a"));
      link.href = "#year-" + year;
      link.textContent = year;
      link.addEventListener("click", function (e) {
        e.preventDefault(); // the theme's search would treat a #year in the address as a search term
        chosen = link;
        heading.scrollIntoView();
        mark();
      });
      return link;
    });
    list.parentNode.insertBefore(nav, list);

    function mark() {
      var current = null;
      var atBottom = window.innerHeight + window.scrollY >= document.documentElement.scrollHeight - 2;
      headings.forEach(function (heading, i) {
        var shown = heading.offsetParent !== null; // searching can hide a whole year
        links[i].hidden = !shown;
        if (shown && (!current || atBottom || heading.getBoundingClientRect().top < 160)) current = links[i];
      });
      if (chosen && !chosen.hidden) current = chosen;
      links.forEach(function (link) {
        if (link === current) link.setAttribute("aria-current", "true");
        else link.removeAttribute("aria-current");
      });
    }
    ["wheel", "touchmove", "keydown", "mousedown"].forEach(function (type) {
      window.addEventListener(
        type,
        function (e) {
          if (e.type === "wheel" || e.type === "touchmove" || !nav.contains(e.target)) chosen = null;
        },
        { passive: true }
      );
    });
    window.addEventListener("scroll", mark, { passive: true });
    new MutationObserver(mark).observe(list, { subtree: true, attributes: true, attributeFilter: ["class", "style"] });
    mark();
  });
</script>

<style>
  /* Bright: title and own name. Grey: co-authors. Coral: venue. Theme colour: everything clickable. */
  .publications .author { color: color-mix(in srgb, var(--global-text-color) 62%, var(--global-bg-color)); }
  .publications .author .me { color: var(--global-text-color); font-weight: 700; }
  .publications .author + .periodical { color: #b4453c; }
  html[data-theme="dark"] .publications .author + .periodical { color: #e5938c; }
  .publications .links a.btn { color: var(--global-theme-color) !important; background: transparent !important; border: 0 !important; padding: 0.2rem 0 !important; margin: 0 1.25rem 0 0 !important; font-weight: 700; text-transform: none; }
  .publications .links a.btn:hover, .publications .links a.btn:focus-visible { text-decoration: underline; text-underline-offset: 0.25em; }
</style>

<script>
  document.addEventListener("DOMContentLoaded", function () {
    var mine = /(Moodur\s+Narayanan|M\.\s*N\.)\s+Aditya/;
    document.querySelectorAll(".publications .author").forEach(function (author) {
      Array.prototype.slice.call(author.childNodes).forEach(function (node) {
        var found = node.nodeType === 3 && node.textContent.match(mine);
        if (!found) return;
        var name = node.splitText(found.index);
        name.splitText(found[0].length);
        var span = document.createElement("span");
        span.className = "me";
        author.replaceChild(span, name);
        span.appendChild(name);
      });
    });
  });
</script>

<style>
  .publications .author + .periodical em { color: inherit; }
  .publications .links a.btn { font-size: 0.95rem !important; }
</style>

<style>
  /* Breathing room between the fixed year list and the page content. */
  @media (min-width: 1220px) {
    .container[role="main"] { padding-left: 4rem !important; }
  }
</style>
