# Replaces the theme's purple light-mode accent with deep teal, and sets a warm page background.
Jekyll::Hooks.register [:pages, :documents], :post_render do |page|
  next unless page.output&.include?("</head>")

  style = '<style>:root { --global-theme-color: #0f766e; --global-hover-color: #0f766e; --global-bg-color: #faf9f6; --global-card-bg-color: #faf9f6; } html[data-theme="dark"] { --global-bg-color: #161614; --global-card-bg-color: #1e1e1b; }</style>'
  page.output = page.output.sub("</head>") { "#{style}</head>" }
end

# Uses Hanken Grotesk on every page. The font files are in assets/fonts.
Jekyll::Hooks.register [:pages, :documents], :post_render do |page|
  next unless page.output&.include?("</head>")

  base = "#{page.site.config['baseurl']}/assets/fonts/hanken-grotesk"
  style = <<~CSS
    <style>
      @font-face { font-family: "Hanken Grotesk"; font-style: normal; font-weight: 100 900; font-display: swap; src: url("#{base}-latin-wght-normal.woff2") format("woff2"); unicode-range: U+0000-00FF, U+2000-206F, U+20AC, U+2122; }
      @font-face { font-family: "Hanken Grotesk"; font-style: italic; font-weight: 100 900; font-display: swap; src: url("#{base}-latin-wght-italic.woff2") format("woff2"); unicode-range: U+0000-00FF, U+2000-206F, U+20AC, U+2122; }
      @font-face { font-family: "Hanken Grotesk"; font-style: normal; font-weight: 100 900; font-display: swap; src: url("#{base}-latin-ext-wght-normal.woff2") format("woff2"); unicode-range: U+0100-02AF, U+1E00-1EFF; }
      body, h1, h2, h3, h4, h5, h6, p, li, a, input, button, th, td, .navbar { font-family: "Hanken Grotesk", system-ui, sans-serif !important; }
      body, p, li, td { font-weight: 400; }
      h1, h2, h3, .post-title { font-weight: 700 !important; }
      strong, b, th { font-weight: 700; }
      body { line-height: 1.6; }
      html[data-theme="dark"] { --global-text-color: #d6d3cb; }
      html[data-theme="dark"] strong, html[data-theme="dark"] h1, html[data-theme="dark"] h2, html[data-theme="dark"] h3 { color: #f5f3ee; }
    </style>
  CSS
  page.output = page.output.sub("</head>") { "#{style}</head>" }
end
