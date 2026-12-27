# frozen_string_literal: true

# Makes the version stamp on main.css (main.css?v=...) follow this site's own
# stylesheet. al_folio_core computes the stamp from the theme's Sass files only,
# so edits to assets/css/main.scss left it unchanged and browsers kept the old
# styles for up to ten minutes, even on a reloaded page. Here the theme's stamp is combined with a
# digest of the local file. If the theme ever does this itself, delete this file.

require "digest"

module SiteCssCacheBust
  LOCAL_STYLESHEET = File.expand_path("../assets/css/main.scss", __dir__)

  def bust_css_cache(file_name)
    url, theme_stamp = super.split("?v=", 2)
    stamp = Digest::MD5.hexdigest("#{theme_stamp}#{Digest::MD5.file(LOCAL_STYLESHEET).hexdigest}")
    "#{url}?v=#{stamp}"
  end
end

Liquid::Template.register_filter(SiteCssCacheBust)
