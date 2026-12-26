# Post-process the Doxygen output before doxysphinx (see README-DOC.md).

# doxygen >= 1.13 writes CSS relative colors, e.g.
#   hsl(from var(--note-color-bg) h s calc(l + var(--fragment-highlight-filter)))
# which the libsass compiler used by doxysphinx cannot parse, so
# `make doxysphinx` aborts. Replace them by the base color.
css = './doxygen/html/doxygen.css'
if File.exist?(css)
  txt = File.read(css)
  fix = txt.gsub(/hsl\(from (var\(--[\w-]+\)|#\h+) h s calc\(l \+ (?:var\(--[\w-]+\)|-?[\d.]+)\)\)/, '\\1')
  if fix != txt
    File.write(css, fix)
    puts "filter: patched CSS relative colors in #{css}"
  end
end

# doxygen adds a hidden link to doxygen_crawl.html (a page for web crawlers)
# that doxysphinx does not publish: drop it to avoid a broken link
page = './doxygen/html/index.html'
if File.exist?(page)
  txt = File.read(page)
  fix = txt.gsub('<a href="doxygen_crawl.html"></a>', '')
  File.write(page, fix) if fix != txt
end
