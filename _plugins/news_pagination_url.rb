Jekyll::Hooks.register :site, :pre_render do |site|
  site.pages.each do |page|
    first_page_url = page.data["first_page_url"]
    next unless first_page_url && page.pager

    # The pagination template's path supplies the prefix for pages 2 and up.
    pagination = page.pager.to_liquid.merge("first_page_path" => first_page_url)
    if pagination["page"] == 1
      page.set_url(first_page_url)
      page.data["permalink"] = first_page_url
      pagination["page_path"] = first_page_url
    end
    pagination["previous_page_path"] = first_page_url if pagination["previous_page"] == 1
    page.pager = pagination
  end
end
