# frozen_string_literal: true

# Jekyll's `exclude:` setting is only applied to the site source; files coming
# from a theme gem are collected by Jekyll::ThemeAssetsReader, which ignores it.
# Minimal Mistakes ships the unbundled sources of its JavaScript alongside the
# concatenated main.min.js that pages actually load, so without this hook every
# build copies ~400 KB of dead code (jQuery included) into _site.
UNUSED_THEME_ASSETS = %r{\A/assets/js/(_main\.js|plugins/|vendor/)}

Jekyll::Hooks.register :site, :post_read do |site|
  site.static_files.reject! { |file| file.relative_path.match?(UNUSED_THEME_ASSETS) }
end
