# Capitalises the "email" entry that the theme adds to the search popup.
Jekyll::Hooks.register [:pages, :documents], :post_render do |page|
  next unless page.output

  page.output = page.output.gsub(/(id: 'social-email',\s*title: )'email'/) { "#{$1}'Email'" }
end
