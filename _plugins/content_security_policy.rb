# Adds a Content-Security-Policy via <meta http-equiv>, since GitHub Pages
# serves static files with no custom HTTP response headers support.
#
# Known limitations of a meta-tag CSP (vs. a real header):
#   - frame-ancestors, report-uri/report-to, and sandbox cannot be set this way
#     (browsers ignore them in a meta tag) and are intentionally left out below.
#   - Only applies to resources parsed after this tag, which is why it's
#     injected immediately after <head> opens rather than before </head>.
#
# Cloudflare Web Analytics (static.cloudflareinsights.com for the beacon script,
# cloudflareinsights.com for the data the beacon sends) is allowlisted below in
# anticipation of _config.yml's analytics.cloudflare token being filled in — the
# gem renders the beacon script whenever that value is non-blank, with no way to
# gate the CSP on it from this plugin. If you later remove the Cloudflare token
# instead of using it, these two origins can be dropped back out.
#
# Origins below were enumerated from _config.yml's third_party_libraries block
# (all served from cdn.jsdelivr.net), the GitHub API fetch in _pages/projects.md,
# the three GitHub-stats image widgets on the Projects page, the google_fonts
# entry in third_party_libraries (fonts.googleapis.com + fonts.gstatic.com for
# the actual font files it references), and the Altmetric/Dimensions
# publication badge scripts enabled via enable_publication_badges in
# _config.yml (d1bxh8uas1mnw7.cloudfront.net, badge.dimensions.ai) — the latter
# two live in the jekyll-scholar/al_folio_citations gem's own layout, so they
# were only caught by live-testing in a browser, not by the static source scan.
# This policy was verified by running `bundle exec jekyll serve` and checking
# devtools console on /, /publications/ and /projects/ for CSP violations; all
# three came back clean after the fixes above. Re-check the console after any
# future change that adds a new external resource (a new third_party_libraries
# entry, a new badge, giscus being wired up, etc.) rather than assuming this
# list is still complete.
#
# Giscus is NOT allowlisted: _config.yml's giscus block has blank
# repo_id/category_id, so it is not wired up yet. If you enable it, add
# https://giscus.app to script-src, style-src and frame-src, then re-test.
#
# 'unsafe-inline' is required for both script-src and style-src because this
# site has many inline <script>/<style> blocks (About, Projects, Achievements,
# Teaching pages; the theme_color.rb and cv_logo_inject.rb injected styles) and
# there is no nonce/hash build step to avoid it. This means the CSP cannot stop
# inline script execution if an XSS ever occurred — its real value here is
# restricting which *external* origins can load script/style/font/image/fetch
# resources at all, as a defense against a compromised dependency or CDN.
#
# Not yet needed, but watch for it: some of al-folio's optional libraries
# (e.g. Vega-Lite, Mermaid) may need 'unsafe-eval' added to script-src if you
# turn on a feature flag that uses them — add it only if the console actually
# shows a violation for it.
Jekyll::Hooks.register [:pages, :documents], :post_render do |page|
  next unless page.output&.match?(/<head[^>]*>/)

  csp_directives = [
    "default-src 'self'",
    "script-src 'self' 'unsafe-inline' https://cdn.jsdelivr.net https://d1bxh8uas1mnw7.cloudfront.net https://badge.dimensions.ai https://embed.altmetric.com https://static.cloudflareinsights.com",
    "style-src 'self' 'unsafe-inline' https://cdn.jsdelivr.net https://fonts.googleapis.com https://badge.dimensions.ai",
    "font-src 'self' data: https://cdn.jsdelivr.net https://fonts.gstatic.com",
    "img-src 'self' data: https://streak-stats.demolab.com https://github-stats-extended.vercel.app https://github-profile-trophy.vercel.app",
    "connect-src 'self' https://api.github.com https://badge.dimensions.ai https://cloudflareinsights.com",
    "object-src 'none'",
    "base-uri 'self'",
    "form-action 'self'",
  ].join('; ')

  meta = %(<meta http-equiv="Content-Security-Policy" content="#{csp_directives}">)
  page.output = page.output.sub(/<head[^>]*>/) { |opening_tag| "#{opening_tag}#{meta}" }
end
