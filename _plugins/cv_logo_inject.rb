# _plugins/cv_logo_inject.rb
#
# 1. Rewrites year-only date badges on the CV page with month+year
# 2. Injects institution logos into the left date column via JS
# 3. Injects ResearchGate social icon on the about page

MONTHS = %w[Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec]

def cv_format_date(d)
  s = d.to_s.strip
  return s if s == "present" || s.empty?
  parts = s.split('-')
  return parts[0] if parts.length < 2 || parts[1].to_i == 0
  "#{MONTHS[parts[1].to_i - 1]} #{parts[0]}"
end

Jekyll::Hooks.register :pages, :post_render do |page|
  next unless page.url == "/cv/" || page.url == "/cv/index.html"
  next unless page.output_ext == ".html"

  cv_root = ((page.site.data["cv"] || {})["cv"] || {})
  sections = cv_root["sections"] || {}
  all_entries = (sections["Experience"] || []) + (sections["Education"] || [])

  output = page.output.dup
  all_entries.each do |entry|
    s = cv_format_date(entry["start_date"])
    e = cv_format_date(entry["end_date"])
    full_date = "#{s} - #{e}"
    output.sub!(%r{(<span\b[^>]*\bmin-width:\s*75px[^>]*>)\d{4}[^<]*(</span>)}) do
      "#{$1}#{full_date}#{$2}"
    end
  end
  page.output = output

  script = <<~JS
    <style>
    .cv-logo {
      display: block;
      width: 88px;
      height: 88px;
      object-fit: contain;
      margin: 0 auto 8px auto;
      border-radius: 6px;
      background: #fff;
      padding: 3px;
      box-shadow: 0 1px 4px rgba(0,0,0,.25);
    }
    .cv .card ul.list-group > li.list-group-item {
      list-style: none !important;
    }
    .cv .card ul.list-group > li.list-group-item::marker {
      content: none !important;
    }
    /* Same width for every entry, so dates, logos and titles line up. */
    .cv div.date-column {
      display: flex;
      flex-direction: column;
      align-items: center;
      flex: 0 0 180px;
      width: 180px;
      max-width: 180px;
      padding-top: 0;
    }
    .cv .card li.list-group-item > .row {
      flex-wrap: nowrap;
      align-items: flex-start;
      padding: 0.75rem 0;
    }
    .cv .card li.list-group-item > .row > div:not(.date-column) {
      flex: 1 1 0;
      min-width: 0;
    }
    .cv-open {
      background: none;
      border: 0;
      padding: 0;
      cursor: pointer;
      color: var(--global-theme-color);
    }
    .cv-dialog {
      width: min(640px, 92vw);
      max-height: 80vh;
      overflow-y: auto;
      padding: 1.25rem 1.5rem;
      border: 1px solid var(--global-divider-color);
      border-radius: 10px;
      background: var(--global-bg-color);
      color: var(--global-text-color);
    }
    .cv-dialog::backdrop {
      background: rgba(0, 0, 0, 0.65);
    }
    .cv-dialog-close {
      float: right;
      background: none;
      border: 0;
      cursor: pointer;
      font-size: 1.5rem;
      line-height: 1;
      color: var(--global-text-color);
    }
    .cv-dialog h4 {
      margin: 0 0 0.25rem;
    }
    .cv-dialog p {
      margin: 0 0 0.75rem;
      opacity: 0.75;
    }
    .cv-proof {
      background: none;
      border: 0;
      padding: 0;
      cursor: pointer;
      color: var(--global-theme-color);
    }
    .cv-cert {
      display: block;
      max-width: 100%;
      height: auto;
      margin-top: 1rem;
    }
    .cv-cert[hidden] {
      display: none;
    }
    .cv-search {
      width: 100%;
      padding: 0.5rem 0.75rem;
      margin: 0.5rem 0;
      background: transparent;
      color: var(--global-text-color);
      border: 1px solid var(--global-divider-color);
      border-radius: 8px;
    }
    .cv-scroll {
      max-height: 520px;
      overflow-y: auto;
    }
    /* Experience page: two columns and compact entries. */
    .post-description { display: none; }
    .cv-cols { display: grid; grid-template-columns: minmax(0, 1.35fr) minmax(0, 1fr); gap: 1rem; align-items: start; }
    .cv-cols > div { min-width: 0; }
    .cv-cols .card { margin-top: 1rem !important; }
    .cv .cv-cols .card li.list-group-item { padding-left: 0; padding-right: 0; }
    .cv .cv-cols .card ul.list-group { padding-left: 15px; }
    .cv .cv-cols .card li.list-group-item > .row { padding: 0.5rem 0; margin: 0; align-items: center; }
    .cv .cv-cols li.list-group-item h6.title { margin-top: 0; line-height: 1.3; }
    .cv .cv-cols div.date-column { flex: 0 0 64px; width: 64px; max-width: 64px; padding: 0; position: static; transform: none; align-self: center; }
    .cv .cv-cols .cv-logo { width: 64px; height: 64px; margin: 0; padding: 4px; box-sizing: border-box; }
    .cv .cv-cols li.list-group-item > .row > div:not(.date-column) { margin-top: 0 !important; padding: 0; }
    .cv .cv-cols li.list-group-item h6 { margin-bottom: 0.2rem; }
    .cv-meta { display: flex; flex-wrap: wrap; align-items: center; gap: 0.25rem 0.75rem; font-size: 0.8rem; margin-bottom: 0.2rem; }
    .cv-meta .location { margin: 0; font-size: inherit; }
    .cv .cv-cols .cv-scroll .cv-meta .badge { display: none; } /* work dates are shown in the pop-up */
    .cv-pdf-label { font-size: 1rem; font-weight: 600; margin-left: 0.35rem; vertical-align: middle; }
    .post-title a { display: inline-flex; align-items: center; }
    /* This page is wider than the rest of the site, so the two columns have room. */
    @media (min-width: 992px) { .navbar > .container, .container[role="main"] { max-width: min(1180px, 100%) !important; } }
    .cv .cv-cols li.list-group-item > .row > div:not(.date-column) { padding-left: 0.9rem; }
    /* Taller scroll box on wide screens, so both columns end at about the same height. */
    @media (min-width: 992px) { .cv .cv-cols .cv-scroll { max-height: 630px; } }
    @media (max-width: 991px) { .cv-cols { grid-template-columns: minmax(0, 1fr); gap: 0; } }
    </style>
    <script>
    document.addEventListener("DOMContentLoaded", function () {
      var logoMap = {
        "IEEE EMBS Student Branch Chapter, IIT Kharagpur":               "/assets/img/iit_kgp_logo.png",
        "Farmience AgroTech":                                            "/assets/img/farmience_logo.jpg",
        "DST-ANRF (SERB) Funded Project, SRMIST":                       "/assets/img/srmist_logo_trim.png",
        "SRM Technologies Private Limited":                              "/assets/img/srm_tech_logo_trim.png",
        "National Institute of Technology, Kurukshetra":                 "/assets/img/nit_kuk_logo.png",
        "Indian Institute of Technology, Jammu":                         "/assets/img/iit_jammu_logo.png",
        "Intel Corporation — Unnati Industrial Training Programme":      "/assets/img/intel_logo.svg",
        "National Institute of Technology, Tiruchirappalli":             "/assets/img/nit_trichy_logo.png",
        "Indian Institute of Information Technology, Allahabad":         "/assets/img/iiit_allahabad_logo.png",
        "SRM Institute of Science and Technology":                       "/assets/img/srmist_logo_trim.png"
      };
      document.querySelectorAll("li.list-group-item").forEach(function (item) {
        var companyEl = item.querySelector("h6:not(.title)");
        if (!companyEl) return;
        var company = companyEl.textContent.trim();
        var logoSrc = logoMap[company];
        if (!logoSrc) return;
        var dateCol = item.querySelector("div.date-column");
        if (!dateCol) return;
        var img = document.createElement("img");
        img.src = logoSrc;
        img.alt = company + " logo";
        img.className = "cv-logo";
        dateCol.insertBefore(img, dateCol.firstChild);
        dateCol.classList.add("has-cv-logo");
      });

      var certMap = {
        "IEEE EMBS Student Branch Chapter, IIT Kharagpur": "/assets/img/certificates/exp-ieee-kgp.jpg",
        "Farmience AgroTech": "/assets/img/certificates/exp-farmience.jpg",
        "SRM Technologies Private Limited": "/assets/img/certificates/exp-srm-tech.jpg",
        "Intel Corporation — Unnati Industrial Training Programme": "/assets/img/certificates/exp-intel.jpg",
        "National Institute of Technology, Kurukshetra": "/assets/img/certificates/exp-nit-kurukshetra.jpg",
        "Indian Institute of Information Technology, Allahabad": "/assets/img/certificates/exp-iiit-allahabad.jpg",
        "National Institute of Technology, Tiruchirappalli": "/assets/img/certificates/exp-nit-trichy.jpg",
        "Indian Institute of Technology, Jammu": "/assets/img/certificates/exp-iit-jammu.jpg"
      };

      // Show experience and education bullets in a dialog box.
      document.querySelectorAll("li.list-group-item").forEach(function (item) {
        var roleEl = item.querySelector("h6.title");
        var companyEl = item.querySelector("h6:not(.title)");
        var bullets = item.querySelector("ul.items");
        if (!roleEl || !companyEl || !bullets) return;
        var company = companyEl.textContent.trim();
        var dates = item.querySelector("div.date-column span");
        // Saved before the bullets move, so search still covers them.
        item.setAttribute("data-cv-search", item.textContent.toLowerCase());

        function add(parent, tag, className, text) {
          var el = document.createElement(tag);
          el.className = className;
          el.textContent = text;
          parent.appendChild(el);
          return el;
        }
        var dialog = document.createElement("dialog");
        dialog.className = "cv-dialog";
        dialog.setAttribute("aria-label", roleEl.textContent.trim() + ", " + company);
        var close = add(dialog, "button", "cv-dialog-close", "×");
        close.type = "button";
        close.setAttribute("aria-label", "Close");
        add(dialog, "h4", "", roleEl.textContent.trim());
        add(dialog, "p", "", company + (dates ? " · " + dates.textContent.trim() : ""));

        var open = document.createElement("button");
        open.type = "button";
        open.className = "cv-open " + companyEl.className; // same indent as the organisation name
        open.textContent = "View details";
        bullets.parentNode.insertBefore(open, bullets);
        dialog.appendChild(bullets);

        if (certMap[company]) {
          var proof = add(dialog, "button", "cv-proof", "View certificate");
          proof.type = "button";
          proof.setAttribute("aria-expanded", "false");
          var cert = add(dialog, "img", "cv-cert", "");
          cert.loading = "lazy";
          cert.hidden = true;
          cert.alt = "Certificate: " + company;
          cert.src = certMap[company];
          var showCert = function (on) {
            cert.hidden = !on;
            proof.setAttribute("aria-expanded", on);
            proof.textContent = (on ? "Hide" : "View") + " certificate";
          };
          proof.addEventListener("click", function () { showCert(cert.hidden); });
          dialog.addEventListener("close", function () { showCert(false); });
        }
        document.body.appendChild(dialog);

        open.addEventListener("click", function () {
          dialog.showModal();
        });
        close.addEventListener("click", function () {
          dialog.close();
        });
        // A click on the dimmed area outside the box closes it.
        dialog.addEventListener("click", function (event) {
          var box = dialog.getBoundingClientRect();
          var outside = event.clientX < box.left || event.clientX > box.right || event.clientY < box.top || event.clientY > box.bottom;
          if (event.target === dialog && outside) dialog.close();
        });
      });

      // Search box and scroll area for the Experience card only.
      document.querySelectorAll(".card").forEach(function (card) {
        var heading = card.querySelector("h3, .card-title");
        var list = card.querySelector("ul.list-group");
        if (!heading || !list || heading.textContent.trim() !== "Experience") return;
        var search = document.createElement("input");
        search.type = "search";
        search.className = "cv-search";
        search.placeholder = "Search experience";
        search.setAttribute("aria-label", "Search experience");
        var empty = document.createElement("p");
        empty.textContent = "No matching experience.";
        empty.style.display = "none";
        list.parentNode.insertBefore(search, list);
        list.parentNode.insertBefore(empty, list);
        list.classList.add("cv-scroll");
        search.addEventListener("input", function () {
          var query = search.value.trim().toLowerCase();
          var matches = 0;
          Array.prototype.forEach.call(list.children, function (item) {
            var text = item.getAttribute("data-cv-search") || item.textContent.toLowerCase();
            var match = text.indexOf(query) !== -1;
            item.style.display = match ? "" : "none";
            if (match) matches++;
          });
          empty.style.display = matches ? "none" : "";
          list.scrollTop = 0;
        });
      });
      // Compact entries: a small logo, with dates and place on one line.
      document.querySelectorAll(".cv li.list-group-item").forEach(function (item) {
        var dateCol = item.querySelector("div.date-column");
        var company = item.querySelector("h6:not(.title)");
        if (!dateCol || !company) return;
        var meta = document.createElement("div");
        meta.className = "cv-meta";
        var badge = dateCol.querySelector("span.badge");
        var place = dateCol.querySelector(".location");
        if (badge) meta.appendChild(badge);
        if (place) meta.appendChild(place);
        company.parentNode.insertBefore(meta, company.nextSibling);
        item.querySelectorAll(".ml-md-4").forEach(function (el) {
          el.classList.remove("ml-1", "ml-md-4");
        });
        company.parentNode.classList.remove("mt-2", "mt-md-0"); // equal space above and below, so the logo sits in the middle
        var table = dateCol.querySelector("table");
        if (table) table.remove();
      });

      // Two columns: work experience on the left, the short sections on the right.
      var cards = {};
      document.querySelectorAll(".cv .card").forEach(function (card) {
        var heading = card.querySelector("h3, .card-title");
        if (heading) cards[heading.textContent.trim()] = card;
      });
      if (cards["Contact Information"]) cards["Contact Information"].remove();
      if (cards.Experience) {
        var cols = document.createElement("div");
        cols.className = "cv-cols";
        var left = cols.appendChild(document.createElement("div"));
        var right = cols.appendChild(document.createElement("div"));
        cards.Experience.parentNode.insertBefore(cols, cards.Experience);
        left.appendChild(cards.Experience);
        ["Education", "Skills", "Languages"].forEach(function (name) {
          if (cards[name]) right.appendChild(cards[name]);
        });
        cards.Experience.querySelector("h3, .card-title").textContent = "Work experience";
      }

      // Education: a short card, with the full degree name and place in the pop-up.
      var study = cards.Education && cards.Education.querySelector("li.list-group-item");
      if (study) {
        var title = study.querySelector("h6.title");
        var school = study.querySelector("h6:not(.title)");
        var area = school && school.parentNode.querySelectorAll("h6:not(.title)")[1];
        var where = study.querySelector(".location");
        var details = Array.prototype.find.call(document.querySelectorAll("dialog.cv-dialog"), function (d) {
          return d.getAttribute("aria-label") === title.textContent.trim() + ", " + school.textContent.trim();
        });
        var bulletList = details && details.querySelector("ul.items");
        if (bulletList && area && where) {
          [where, area].forEach(function (el) {
            var bullet = document.createElement("li");
            bullet.textContent = el.textContent.trim();
            bulletList.insertBefore(bullet, bulletList.firstChild);
            el.remove();
          });
          (title.querySelector("a") || title).textContent = "B.Tech ECE (Data Science)";
        }
      }

      // Label the download button as the CV.
      var pdf = document.querySelector(".post-title a");
      if (pdf) {
        pdf.setAttribute("aria-label", "Download CV (PDF)");
        var label = document.createElement("span");
        label.className = "cv-pdf-label";
        label.textContent = "CV";
        pdf.appendChild(label);
      }
    });
    </script>
  JS

  page.output = page.output.sub("</body>", script + "\n</body>")
end

# --- 3. Inject ResearchGate social icon on the about page ---
Jekyll::Hooks.register :pages, :post_render do |page|
  next unless page.url == "/" || page.url == "/index.html"
  next unless page.output_ext == ".html"

  rg_link = ' <a href="https://www.researchgate.net/profile/M-N-Aditya-2" title="ResearchGate" rel="external nofollow noopener" target="_blank"><i class="ai ai-researchgate"></i></a>'

  # Insert after the ORCID icon link (last social icon before our addition)
  page.output = page.output.sub(
    %r{(ai-orcid[^<]*</i></a>)},
    "\\1#{rg_link}"
  )

  # Remove the RSS icon (replace it, do not keep both)
  page.output = page.output.gsub(%r{<a[^>]+href=['"]/feed\.xml['"][^>]*>.*?</a>}m, "")
  page.output = page.output.gsub(%r{<a[^>]+[^>]*fa-rss[^<]*</i></a>}m, "")
end
