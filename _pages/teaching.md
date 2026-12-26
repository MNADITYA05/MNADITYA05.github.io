---
layout: page
permalink: /talks/
title: Talks
description: Invited talks, guest lectures, and workshops.
nav: true
nav_order: 6
---

<ul class="list-group list-group-flush">

  <li class="list-group-item d-flex justify-content-between align-items-start">
    <div>
      <strong>Code to Core: C Programming</strong><br>
      <span class="text-muted">Dept. of ECE, SRMIST</span><br>
      <button type="button" class="talk-btn" data-open="talk-c-workshop">View details</button>
    </div>
    <span class="badge bg-secondary">2026</span>
  </li>

  <li class="list-group-item d-flex justify-content-between align-items-start">
    <div>
      <strong>AI and Computer Vision in Hydroponic Farming</strong><br>
      <span class="text-muted">Chettinad-Sarvalokaa Education International School</span><br>
      <button type="button" class="talk-btn" data-open="talk-hydroponics">View details</button>
    </div>
    <span class="badge bg-secondary">2025</span>
  </li>

  <li class="list-group-item d-flex justify-content-between align-items-start">
    <div>
      <strong>EV Charging</strong><br>
      <span class="text-muted">IE(I) Kattankulathur Local Centre</span><br>
      <button type="button" class="talk-btn" data-open="talk-ev-charging">View details</button>
    </div>
    <span class="badge bg-secondary">2024</span>
  </li>

</ul>

<dialog class="talk-dialog" tabindex="-1" id="talk-c-workshop" aria-labelledby="talk-c-workshop-title">
  <button type="button" class="talk-close" aria-label="Close">&times;</button>
  <h4 id="talk-c-workshop-title">Code to Core: C Programming</h4>
  <p class="text-muted">Dept. of ECE, SRMIST · 2026</p>
  <ul>
    <li>Two-day hands-on training, 9–10 February 2026</li>
    <li>Conducted sessions and provided technical assistance</li>
    <li>Organised by the Dept. of ECE; certificate issued under student club Team Embelligence</li>
  </ul>
  <button type="button" class="talk-btn talk-proof" aria-expanded="false" data-kind="certificate">View certificate</button>
  <img hidden loading="lazy" src="{{ '/assets/img/certificates/code-to-core.jpg' | relative_url }}" alt="Certificate: Code to Core: C Programming">
</dialog>

<dialog class="talk-dialog" tabindex="-1" id="talk-hydroponics" aria-labelledby="talk-hydroponics-title">
  <button type="button" class="talk-close" aria-label="Close">&times;</button>
  <h4 id="talk-hydroponics-title">AI and Computer Vision in Hydroponic Farming</h4>
  <p class="text-muted">Chettinad-Sarvalokaa Education International School · 2025</p>
  <ul>
    <li>Led a session for high school students on behalf of Farmience</li>
    <li>Introduced how AI and computer vision are used in hydroponic systems</li>
    <li>Focused on how technology can support food growing in cities</li>
  </ul>
  <button type="button" class="talk-btn talk-proof" aria-expanded="false" data-kind="appreciation letter">View appreciation letter</button>
  <img hidden loading="lazy" src="{{ '/assets/img/certificates/chettinad-letter.jpg' | relative_url }}" alt="Appreciation letter: AI and Computer Vision in Hydroponic Farming">
</dialog>

<dialog class="talk-dialog" tabindex="-1" id="talk-ev-charging" aria-labelledby="talk-ev-charging-title">
  <button type="button" class="talk-close" aria-label="Close">&times;</button>
  <h4 id="talk-ev-charging-title">EV Charging</h4>
  <p class="text-muted">IE(I) Kattankulathur Local Centre · 2024</p>
  <ul>
    <li>Speaker at “Signal Intelligence: Winter School on Image and Signal Processing”</li>
    <li>The winter school ran 9–13 September 2024</li>
    <li>Organised with the Dept. of ECE, SRMIST</li>
  </ul>
  <button type="button" class="talk-btn talk-proof" aria-expanded="false" data-kind="certificate">View certificate</button>
  <img hidden loading="lazy" src="{{ '/assets/img/certificates/iei-winter-school.jpg' | relative_url }}" alt="Certificate: EV Charging">
</dialog>

<style>
  .talk-btn { background: none; border: 0; padding: 0; color: var(--global-theme-color); cursor: pointer; }
  .talk-btn:hover { text-decoration: underline; }
  .talk-dialog { width: min(640px, 92vw); max-height: 85vh; padding: 1.5rem; border-radius: 8px;
    border: 1px solid var(--global-divider-color); background: var(--global-bg-color); color: var(--global-text-color); }
  .talk-dialog::backdrop { background: rgba(0, 0, 0, 0.6); }
  .talk-dialog h4 { margin-right: 2rem; }
  .talk-dialog img { display: block; max-width: 100%; height: auto; margin-top: 1rem; }
  .talk-dialog img[hidden] { display: none; }
  .talk-close { float: right; background: none; border: 0; font-size: 1.5rem; line-height: 1; color: inherit; cursor: pointer; }
  .list-group-flush > li.list-group-item { cursor: pointer; padding-left: 0.75rem; padding-right: 0.75rem; transition: background-color 0.15s; }
  .list-group-flush > li.list-group-item:hover, .list-group-flush > li.list-group-item:focus-within { background-color: color-mix(in srgb, var(--global-theme-color) 10%, transparent); }
  @media (prefers-reduced-motion: reduce) { .list-group-flush > li.list-group-item { transition: none; } }
  .list-group-flush { padding-left: 0; }
  .list-group-flush > li.list-group-item { padding-top: 0.9rem; padding-bottom: 0.9rem; background: transparent; color: inherit; border-top: 1px solid var(--global-divider-color); }
  .list-group-flush > li.list-group-item:hover, .list-group-flush > li.list-group-item:focus-within { background: color-mix(in srgb, var(--global-theme-color) 10%, transparent); }
  .talk-dialog:focus { outline: none; }
  .talk-close:focus { outline: none; }
  .talk-close:focus-visible { outline: 2px solid var(--global-theme-color); }
  .talk-close { width: 2rem; height: 2rem; padding: 0; border-radius: 50%; }
</style>

<script>
  (function () {
    document.querySelectorAll("[data-open]").forEach(function (btn) {
      btn.addEventListener("click", function () {
        var dialog = document.getElementById(btn.dataset.open);
        dialog.showModal();
        dialog.focus();
      });
    });
    document.querySelectorAll(".talk-dialog").forEach(function (dialog) {
      var proof = dialog.querySelector(".talk-proof");
      var img = dialog.querySelector("img");
      function show(on) {
        img.hidden = !on;
        proof.setAttribute("aria-expanded", on);
        proof.textContent = (on ? "Hide " : "View ") + proof.dataset.kind;
      }
      proof.addEventListener("click", function () { show(img.hidden); });
      dialog.querySelector(".talk-close").addEventListener("click", function () { dialog.close(); });
      dialog.addEventListener("click", function (e) {
        var r = dialog.getBoundingClientRect();
        if (e.clientX < r.left || e.clientX > r.right || e.clientY < r.top || e.clientY > r.bottom) {
          if (e.detail) dialog.close();
        }
      });
      dialog.addEventListener("close", function () { show(false); });
    });
    document.querySelectorAll(".list-group-flush > li.list-group-item").forEach(function (row) {
      row.addEventListener("click", function (e) {
        if (e.target.closest("button, a") || String(window.getSelection())) return;
        row.querySelector("[data-open]").click();
      });
    });
  })();
</script>
