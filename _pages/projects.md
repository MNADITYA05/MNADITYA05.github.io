---
layout: page
title: Projects
permalink: /projects/
description: Selected research and applied machine learning projects.
nav: true
nav_order: 3
github_user: MNADITYA05
featured:
  - DentoSeg-SSL-Self-Supervised-Dental-Panoramic-Segmentation
  - TinyFedPrompt
  - DealSight
hidden:
  - MNADITYA05.github.io
  - MNADITYA05
---

<style>
  .gh-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 1rem; margin-bottom: 2rem; }
  .gh-card { border: 1px solid var(--global-divider-color); border-radius: 8px; padding: 1rem; }
  #gh-all { max-height: 420px; overflow-y: auto; padding-right: 0.75rem; }
  .gh-row { border-bottom: 1px solid var(--global-divider-color); padding: 0.8rem 0; }
  .gh-name { font-weight: 600; overflow-wrap: anywhere; }
  .gh-lang { float: right; font-size: 0.85rem; opacity: 0.7; margin-left: 0.5rem; }
  .gh-desc { margin: 0.4rem 0 0; }
  .gh-search { width: 100%; padding: 0.5rem 0.75rem; margin: 0.5rem 0; background: transparent; color: var(--global-text-color); border: 1px solid var(--global-divider-color); border-radius: 8px; }
  .gh-activity { text-align: center; margin-top: 2rem; }
  .gh-activity img { max-width: 100%; height: auto; }
  .gh-cards { display: flex; flex-wrap: wrap; gap: 0.75rem; margin-bottom: 1rem; text-align: left; }
  .gh-stat { flex: 1 1 300px; min-width: 0; background: #1a1b27; border-radius: 8px; padding: 1.25rem 1.5rem; }
  .gh-stat[hidden] { display: none; }
  .gh-stat h3 { color: #70a5fd; font-size: 1.2rem; font-weight: 600; margin: 0 0 0.75rem; }
  .gh-crop { height: 104px; width: 300px; max-width: 100%; margin: 0 auto; overflow: hidden; }
  .gh-crop img { display: block; width: 300px; height: 195px; margin-top: -52px; }
  .gh-figures { display: grid; grid-template-columns: repeat(3, 1fr); text-align: center; color: #70a5fd; font: 400 14px/1.5 "Segoe UI", Ubuntu, sans-serif; }
  .gh-stat .gh-figures div, .gh-stat .gh-figures strong { color: #70a5fd; }
  .gh-figures[hidden] { display: none; }
  .gh-figures strong { display: block; font-size: 28px; font-weight: 700; margin-bottom: 0.25rem; }
  .gh-bar { height: 10px; border-radius: 5px; margin: 1.25rem 0 1rem; }
  .gh-legend { display: grid; grid-template-columns: 1fr 1fr; gap: 0.6rem 1rem; list-style: none; margin: 0; padding: 0; color: #38bdae; font-size: 0.9rem; }
  .gh-stat .gh-legend li { color: #38bdae; }
  .gh-legend span { display: inline-block; width: 0.7rem; height: 0.7rem; border-radius: 50%; margin-right: 0.4rem; }
</style>

<div id="gh-projects" data-user="{{ page.github_user }}" data-featured="{{ page.featured | join: ',' }}" data-hidden="{{ page.hidden | join: ',' }}">
  <p id="gh-status">Loading projects from GitHub&hellip;</p>
  <div id="gh-featured-section" hidden>
    <h2>Featured</h2>
    <div id="gh-featured" class="gh-grid"></div>
  </div>
  <div id="gh-all-section" hidden>
    <h2>All projects</h2>
    <input type="search" id="gh-search" class="gh-search" placeholder="Search by name, description or language" aria-label="Search projects">
    <p id="gh-empty" hidden>No matching projects.</p>
    <div id="gh-all"></div>
  </div>
</div>

<div class="gh-activity">
  <div class="gh-cards">
    <div class="gh-stat">
      <h3>GitHub Activity</h3>
      <div class="gh-crop"><img src="https://streak-stats.demolab.com/?user={{ page.github_user }}&hide_current_streak=true&hide_longest_streak=true&theme=tokyonight&hide_border=true&card_width=300&background=00000000" alt="Total GitHub contributions" loading="lazy"></div>
      <div id="gh-figures" class="gh-figures" hidden>
        <div><strong id="gh-repo-count"></strong>Repos</div>
        <div><strong id="gh-project-count"></strong>Projects</div>
        <div><strong id="gh-language-count"></strong>Languages</div>
      </div>
    </div>
    <div id="gh-chart" class="gh-stat" hidden>
      <h3>Projects by Language</h3>
      <div id="gh-bar" class="gh-bar" role="img" aria-label="Projects by main language"></div>
      <ul id="gh-legend" class="gh-legend"></ul>
    </div>
  </div>
  <p><a href="https://github.com/{{ page.github_user }}?tab=repositories" target="_blank" rel="noopener noreferrer">More on GitHub &rarr;</a></p>
</div>

<script>
  (function () {
    var root = document.getElementById("gh-projects");
    var status = document.getElementById("gh-status");
    var user = root.dataset.user;
    var featured = root.dataset.featured.split(",");
    var hidden = root.dataset.hidden.split(",");
    function add(parent, tag, className, text) {
      var el = document.createElement(tag);
      el.className = className;
      if (text) el.textContent = text;
      parent.appendChild(el);
      return el;
    }
    function render(repo, container, className) {
      var box = add(container, "div", className);
      if (repo.language) add(box, "span", "gh-lang", repo.language);
      var link = add(box, "a", "gh-name", repo.name);
      link.href = repo.html_url;
      link.target = "_blank";
      link.rel = "noopener noreferrer";
      add(box, "p", "gh-desc", repo.description);
    }
    function drawChart(repos) {
      var counts = {};
      repos.forEach(function (r) {
        var language = r.language || "Other";
        counts[language] = (counts[language] || 0) + 1;
      });
      var entries = Object.keys(counts)
        .map(function (language) {
          return [language, counts[language]];
        })
        .sort(function (a, b) {
          return b[1] - a[1];
        });
      if (entries.length > 5) {
        var other = entries.splice(4).reduce(function (sum, e) {
          return sum + e[1];
        }, 0);
        entries.push(["Other", other]);
      }
      if (!repos.length) return;
      var colors = ["#70a5fd", "#38bdae", "#bf91f3", "#ff9e64", "#f7768e"];
      var start = 0;
      var slices = entries.map(function (e, i) {
        var end = start + (e[1] / repos.length) * 100;
        var slice = colors[i] + " " + start + "% " + end + "%";
        start = end;
        var item = add(document.getElementById("gh-legend"), "li", "");
        add(item, "span", "").style.background = colors[i];
        item.appendChild(document.createTextNode(e[0] + " (" + e[1] + ")"));
        return slice;
      });
      document.getElementById("gh-bar").style.background = "linear-gradient(to right, " + slices.join(", ") + ")";
      document.getElementById("gh-chart").hidden = false;
    }
    fetch("https://api.github.com/users/" + user + "/repos?per_page=100&sort=pushed")
      .then(function (response) {
        if (!response.ok) throw new Error(response.status);
        return response.json();
      })
      .then(function (repos) {
        var shown = repos.filter(function (r) {
          return !r.fork && r.description && hidden.indexOf(r.name) === -1;
        });
        var top = featured
          .map(function (name) {
            return shown.find(function (r) {
              return r.name === name;
            });
          })
          .filter(Boolean);
        var rest = shown.filter(function (r) {
          return top.indexOf(r) === -1;
        });
        top.forEach(function (r) {
          render(r, document.getElementById("gh-featured"), "gh-card");
        });
        rest.forEach(function (r) {
          render(r, document.getElementById("gh-all"), "gh-row");
        });
        document.getElementById("gh-featured-section").hidden = !top.length;
        document.getElementById("gh-all-section").hidden = !rest.length;
        status.hidden = true;
        drawChart(shown);
        var languages = shown.map(function (r) {
          return r.language;
        });
        document.getElementById("gh-repo-count").textContent = repos.length;
        document.getElementById("gh-project-count").textContent = shown.length;
        document.getElementById("gh-language-count").textContent = new Set(languages.filter(Boolean)).size;
        document.getElementById("gh-figures").hidden = false;
        var search = document.getElementById("gh-search");
        search.addEventListener("input", function () {
          var query = search.value.trim().toLowerCase();
          var rows = document.getElementById("gh-all").children;
          var matches = 0;
          rest.forEach(function (r, i) {
            var match = (r.name + " " + r.description + " " + (r.language || "")).toLowerCase().indexOf(query) !== -1;
            rows[i].hidden = !match;
            if (match) matches++;
          });
          document.getElementById("gh-empty").hidden = matches > 0;
        });
      })
      .catch(function () {
        status.textContent = "Projects could not be loaded. Use the GitHub link below.";
      });
  })();
</script>
