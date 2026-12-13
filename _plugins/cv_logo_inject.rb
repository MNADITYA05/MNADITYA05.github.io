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
    </style>
    <script>
    document.addEventListener("DOMContentLoaded", function () {
      var logoMap = {
        "IEEE EMBS Student Branch Chapter, IIT Kharagpur":               "/assets/img/iit_kgp_logo.png",
        "Farmience AgroTech":                                            "/assets/img/farmience_logo.jpg",
        "DST-ANRF (SERB) Funded Project, SRMIST":                       "/assets/img/srmist_logo.jpg",
        "SRM Technologies Private Limited":                              "/assets/img/srm_tech_logo.jpg",
        "National Institute of Technology, Kurukshetra":                 "/assets/img/nit_kuk_logo.png",
        "Indian Institute of Technology, Jammu":                         "/assets/img/iit_jammu_logo.png",
        "Intel Corporation — Unnati Industrial Training Programme":      "/assets/img/intel_logo.svg",
        "National Institute of Technology, Tiruchirappalli":             "/assets/img/nit_trichy_logo.png",
        "Indian Institute of Information Technology, Allahabad":         "/assets/img/iiit_allahabad_logo.png",
        "SRM Institute of Science and Technology":                       "/assets/img/srmist_logo.jpg"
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

      // Put the Education card above the Experience card.
      var cards = {};
      document.querySelectorAll(".card").forEach(function (card) {
        var heading = card.querySelector("h3, .card-title");
        if (heading) cards[heading.textContent.trim()] = card;
      });
      if (cards.Education && cards.Experience) {
        cards.Experience.parentNode.insertBefore(cards.Education, cards.Experience);
      }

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
