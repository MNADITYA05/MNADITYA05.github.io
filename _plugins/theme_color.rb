# Replaces the theme's purple light-mode accent with deep teal. Dark mode is unchanged.
Jekyll::Hooks.register [:pages, :documents], :post_render do |page|
  next unless page.output&.include?("</head>")

  style = "<style>:root { --global-theme-color: #0f766e; --global-hover-color: #0f766e; }</style>"
  page.output = page.output.sub("</head>") { "#{style}</head>" }
end
