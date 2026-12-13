# Removes the theme's footer (copyright and credits bar) from every page.
Jekyll::Hooks.register [:pages, :documents], :post_render do |page|
  next unless page.output

  page.output = page.output.sub(%r{<footer\b[^>]*>.*?</footer>}m, "")
end
