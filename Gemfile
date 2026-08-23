source "https://rubygems.org"

# The site is built and deployed by .github/workflows/main.yml, not by the
# GitHub Pages gem: jekyll-scholar is not on the Pages plugin whitelist, so we
# run a plain, up-to-date Jekyll instead.
#
#   bundle install
#   bundle exec jekyll serve --livereload
#
# To upgrade, run `bundle update`.

gem "jekyll", "~> 4.4"
gem "minimal-mistakes-jekyll", "~> 4.28"

group :jekyll_plugins do
  gem "jekyll-include-cache", "~> 0.2"
  gem "jekyll-paginate", "~> 1.1"
  gem "jekyll-scholar", "~> 7.3"
  gem "jekyll-sitemap", "~> 1.4"
end

# Formerly default gems, unbundled from the stdlib in Ruby 3.4+.
gem "base64", "~> 0.2"
gem "bigdecimal", "~> 3.1"
gem "csv", "~> 3.3"
gem "logger", "~> 1.6"
gem "webrick", "~> 1.9"
