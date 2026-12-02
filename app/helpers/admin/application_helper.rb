# frozen_string_literal: true

module Admin::ApplicationHelper
  NAVIGATION_GROUPS = [
    {label: "内容管理", keys: %w[works infos people]},
    {label: "官网页面", keys: %w[tail_homes tail_home_wallpapers about_pages work_type_pages service_files]},
    {label: "出版与资料", keys: %w[publications portfolios insights pictures]},
    {label: "联系与设置", keys: %w[message project_messages cities map_contacts seos users]}
  ].freeze

  RESOURCE_PRESENTATION = {
    "works" => ["building", "维护官网作品、项目分类与图片"],
    "infos" => ["news", "发布公司动态、行业会议与专业奖项"],
    "people" => ["people", "维护团队成员、个人介绍与城市职位"],
    "tail_homes" => ["home", "更新首页项目、新闻与展示图片"],
    "tail_home_wallpapers" => ["image"],
    "about_pages" => ["page", "维护公司介绍与品牌内容"],
    "work_type_pages" => ["grid", "维护作品分类页面与展示内容"],
    "service_files" => ["folder", "更新专业服务介绍与相关资料"],
    "publications" => ["book", "管理专著、标准规范与论文专利"],
    "portfolios" => ["folder", "维护作品集、封面与 PDF 文件"],
    "insights" => ["book", "管理天华内刊与阅读资料"],
    "pictures" => ["image", "上传和管理网站图片资源"],
    "message" => ["message", "查看客户留言与联系方式"],
    "project_messages" => ["message", "查看项目合作需求与咨询信息"],
    "cities" => ["pin", "维护城市名称与区域信息"],
    "map_contacts" => ["pin", "更新子公司地址与联系电话"],
    "seos" => ["search", "设置页面标题、关键词与描述"],
    "users" => ["people", "管理网站后台的管理员账号"]
  }.freeze

  ICON_PATHS = {
    "grid" => "M3 3h7v7H3z M14 3h7v7h-7z M3 14h7v7H3z M14 14h7v7h-7z",
    "home" => "m3 10 9-7 9 7 M5 9v12h5v-7h4v7h5V9",
    "building" => "M3 21h18 M5 21V7l8-4v18 M13 9h6v12 M8 9h2 M8 13h2 M8 17h2 M16 12h1 M16 16h1",
    "news" => "M4 3h16v18H4z M7 7h10 M7 11h4v4H7z M14 11h3 M14 15h3 M7 18h10",
    "people" => "M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2 M9 11a4 4 0 1 0 0-8 4 4 0 0 0 0 8 M17 4a4 4 0 0 1 0 7 M22 21v-2a4 4 0 0 0-3-3.87",
    "page" => "M14 2H5v20h14V7z M14 2v5h5 M8 12h8 M8 16h8",
    "folder" => "M3 7V4h6l3 3h9v13H3z",
    "book" => "M12 5C8 2 4 3 2 4v16c3-2 7-2 10 0 3-2 7-2 10 0V4c-2-1-6-2-10 1z M12 5v15",
    "image" => "M3 3h18v18H3z m0 14 5-5 4 4 3-3 6 6 M16 7h.01",
    "message" => "M21 15a3 3 0 0 1-3 3H8l-5 3V6a3 3 0 0 1 3-3h12a3 3 0 0 1 3 3z M7 8h10 M7 12h6",
    "pin" => "M20 10c0 6-8 12-8 12S4 16 4 10a8 8 0 1 1 16 0z M15 10a3 3 0 1 0-6 0 3 3 0 0 0 6 0",
    "search" => "M16 10a6 6 0 1 0-12 0 6 6 0 0 0 12 0 m-2 4 6 6",
    "chevron-down" => "m6 9 6 6 6-6",
    "up" => "M12 20V4 m-6 6 6-6 6 6",
    "down" => "M12 4v16 m-6-6 6 6 6-6",
    "grip" => "M9 5h.01 M15 5h.01 M9 12h.01 M15 12h.01 M9 19h.01 M15 19h.01",
    "external" => "M14 3h7v7 M21 3 10 14 M10 3H3v18h18v-7",
    "download" => "M12 3v12 m-5-5 5 5 5-5 M4 16v5h16v-5",
    "attachment" => "m21 11-8 8a6 6 0 0 1-8-8l9-9a4 4 0 0 1 6 6l-9 9a2 2 0 0 1-3-3l8-8",
    "menu" => "M4 6h16 M4 12h16 M4 18h16",
    "close" => "m6 6 12 12 M6 18 18 6",
    "check" => "m5 12 4 4L19 6",
    "alert" => "M12 8v5 M12 17h.01 M12 3 2 21h20z",
    "logout" => "M9 4H3v16h6 M9 12h12 m-5-5 5 5-5 5"
  }.freeze

  SOLID_ICON_PATHS = {
    "chevron-down-small" => "M5.22 8.22a.75.75 0 0 1 1.06 0L10 11.94l3.72-3.72a.75.75 0 1 1 1.06 1.06l-4.25 4.25a.75.75 0 0 1-1.06 0L5.22 9.28a.75.75 0 0 1 0-1.06Z",
    "more" => "M10 3a1.5 1.5 0 1 1 0 3 1.5 1.5 0 0 1 0-3ZM10 8.5a1.5 1.5 0 1 1 0 3 1.5 1.5 0 0 1 0-3ZM11.5 15.5a1.5 1.5 0 1 0-3 0 1.5 1.5 0 0 0 3 0Z",
    "chevron-left" => "M11.78 5.22a.75.75 0 0 1 0 1.06L8.06 10l3.72 3.72a.75.75 0 1 1-1.06 1.06l-4.25-4.25a.75.75 0 0 1 0-1.06l4.25-4.25a.75.75 0 0 1 1.06 0Z",
    "chevron-right" => "M8.22 5.22a.75.75 0 0 1 1.06 0l4.25 4.25a.75.75 0 0 1 0 1.06l-4.25 4.25a.75.75 0 0 1-1.06-1.06L11.94 10 8.22 6.28a.75.75 0 0 1 0-1.06Z",
    "plus" => "M10.75 4.75a.75.75 0 0 0-1.5 0v4.5h-4.5a.75.75 0 0 0 0 1.5h4.5v4.5a.75.75 0 0 0 1.5 0v-4.5h4.5a.75.75 0 0 0 0-1.5h-4.5v-4.5Z",
    "close-small" => "M6.28 5.22a.75.75 0 0 0-1.06 1.06L8.94 10l-3.72 3.72a.75.75 0 1 0 1.06 1.06L10 11.06l3.72 3.72a.75.75 0 1 0 1.06-1.06L11.06 10l3.72-3.72a.75.75 0 0 0-1.06-1.06L10 8.94 6.28 5.22Z",
    "check-circle" => "M10 18a8 8 0 1 0 0-16 8 8 0 0 0 0 16Zm3.857-9.809a.75.75 0 0 0-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 1 0-1.06 1.061l2.5 2.5a.75.75 0 0 0 1.137-.089l4-5.5Z",
    "error-circle" => "M10 18a8 8 0 1 0 0-16 8 8 0 0 0 0 16ZM8.28 7.22a.75.75 0 0 0-1.06 1.06L8.94 10l-1.72 1.72a.75.75 0 0 0 1.06 1.06L10 11.06l1.72 1.72a.75.75 0 0 0 1.06-1.06L11.06 10l1.72-1.72a.75.75 0 0 0-1.06-1.06L10 8.94 8.28 7.22Z"
  }.freeze

  def admin_navigation_groups
    NAVIGATION_GROUPS.map { |group| group.merge(resources: group[:keys].map { |key| Admin::Resource.new(key) }) }
  end

  def admin_resource_description(resource)
    return t("admin.home_wallpaper.description") if resource.key == "tail_home_wallpapers"

    RESOURCE_PRESENTATION.fetch(resource.key).last
  end

  def admin_resource_icon(resource)
    admin_icon(RESOURCE_PRESENTATION.fetch(resource.key).first)
  end

  def admin_form_sections(resource)
    groups = resource.fields.group_by do |field, options|
      if field.start_with?("seo_")
        :seo
      elsif options["type"] == "file_field"
        :media
      elsif options["type"] == "text_area"
        :content
      else
        :basic
      end
    end
    [
      [:basic, "基本信息", "维护名称、分类与展示设置。"],
      [:content, "内容详情", "编辑页面文字与详细介绍。"],
      [:media, "图片与文件", "上传或替换图片与资料，保存后生效。"],
      [:seo, "搜索引擎信息", "设置页面在搜索结果中的标题与描述。"]
    ].filter_map do |key, title, description|
      {key: key, title: title, description: description, fields: groups[key]} if groups[key].present?
    end
  end

  def admin_icon(name, **options)
    if SOLID_ICON_PATHS.key?(name)
      return tag.svg(viewBox: "0 0 20 20", fill: "currentColor", aria: {hidden: true}, class: options.fetch(:class, "admin-icon")) do
        tag.path(d: SOLID_ICON_PATHS.fetch(name), "fill-rule": "evenodd", "clip-rule": "evenodd")
      end
    end
    tag.svg(viewBox: "0 0 24 24", fill: "none", stroke: "currentColor", "stroke-width": 1.5, "stroke-linecap": "round", "stroke-linejoin": "round", aria: {hidden: true}, class: options.fetch(:class, "admin-icon")) do
      tag.path(d: ICON_PATHS.fetch(name))
    end
  end

  def admin_locale_label
    (admin_locale == "cn") ? "中文" : "English"
  end

  def admin_back_path(resource)
    return edit_admin_tail_home_path if resource.key == "tail_home_wallpapers"

    resource.singleton? ? admin_root_path : admin_resource_path(resource)
  end

  def admin_editor_actions(resource)
    case resource.key
    when "tail_homes"
      [{label: t("admin.home_wallpaper.title"), path: admin_edit_tail_home_wallpaper_path, icon: "image", secondary: true}]
    when "tail_home_wallpapers"
      [{label: t("admin.home_wallpaper.home_settings"), path: edit_admin_tail_home_path, icon: "home", secondary: true}]
    else
      []
    end
  end

  def admin_list_path(**changes)
    context = admin_list_context.merge(changes.stringify_keys).compact
    admin_resource_path(@resource, :index, nil, **context.symbolize_keys)
  end

  def admin_clear_filters_path
    admin_resource_path(@resource, :index, nil, **admin_list_context.slice("per_page", "view").symbolize_keys)
  end

  def admin_active_filters
    admin_list_context.slice("q", *@resource.filters.keys).map do |field, value|
      label = if field == "q"
        "搜索：#{value}"
      else
        option = @resource.filter_options(field).find { |_, id| id.to_s == value }
        "#{@resource.filters.fetch(field)}：#{option.first}"
      end
      {label: label, path: admin_list_path(**{field => nil, "page" => nil})}
    end
  end

  def admin_locale_path(locale)
    context = (@resource && action_name == "index") ? admin_list_context.except("page") : {}
    url_for(request.path_parameters.merge(context.symbolize_keys).merge(locale: locale))
  end

  def admin_breadcrumbs(resource = nil, current = nil)
    crumbs = [{label: "工作台", path: admin_root_path}]
    if resource
      crumbs << {label: resource.label, path: (current && resource.allows?(:index)) ? admin_resource_path(resource) : nil}
      crumbs << {label: current} if current
    end
    crumbs
  end

  def admin_index_actions(resource)
    actions = []
    actions << {label: "导出全部 CSV", path: admin_resource_path(resource, :index, nil, format: :csv), icon: "download", secondary: true} if resource.messages?
    actions << {label: "新建", path: admin_resource_path(resource, :new), icon: "plus"} if resource.allows?(:new)
    actions
  end

  def admin_page_numbers(records)
    total = records.total_pages
    current = records.current_page
    pages = ([1, total] + ((current - 1)..(current + 1)).to_a).select { |page| page.between?(1, total) }.uniq.sort
    pages.each_with_index.flat_map { |page, index| (index.positive? && page > pages[index - 1] + 1) ? [nil, page] : [page] }
  end

  def admin_editor_sections(resource, record)
    if resource.key == "tail_home_wallpapers"
      return record.wallpapers.reject(&:marked_for_destruction?).each_with_index.map do |wallpaper, index|
        {key: "wallpaper-#{index + 1}", title: t("admin.home_wallpaper.slide", number: index + 1), icon: "image"}
      end
    end

    sections = admin_form_sections(resource)
    if resource.key == "works"
      sections << {key: :gallery, title: "项目图片", icon: "image"}
    elsif resource.key == "people" && record.persisted?
      sections << {key: "city-roles", title: "城市职位", icon: "pin"}
    elsif resource.key == "pictures" && record.persisted?
      sections << {key: "usage", title: t("admin.picture_usage.title"), icon: "image"}
    end
    sections
  end

  def admin_field_attributes(form, field, hint: nil, **attributes)
    aria = attributes.fetch(:aria, {})
    descriptions = [aria[:describedby]]
    descriptions << "#{form.field_id(field)}_hint" if hint.present?
    if form.object.errors[field].any?
      aria = aria.merge(invalid: true)
      descriptions << "#{form.field_id(field)}_error"
    end
    aria = aria.merge(describedby: descriptions.compact.join(" ")) if descriptions.compact.any?
    aria.empty? ? attributes : attributes.merge(aria: aria)
  end

  def admin_record_label(resource, record)
    field = resource.search_field || (%w[users message project_messages].include?(resource.key) ? "name" : nil)
    name = if resource.key == "pictures"
      record.image.identifier.presence
    elsif field
      record.public_send(field).to_s.presence
    end
    [name, "##{record.id}"].compact.join(" · ")
  end

  def admin_record_picker_selection(source, id)
    @admin_record_picker_selections ||= {}
    @admin_record_picker_selections[[source, id, admin_locale]] ||= begin
      selected = Admin::RecordOptions.new(source, locale: admin_locale).selected(id)
      label = if selected
        "#{selected[:label]} · ##{selected[:id]}"
      elsif id.present?
        t("admin.record_picker.missing", id: id)
      else
        ""
      end
      status = t("admin.record_picker.#{selected[:published] ? "published" : "unpublished"}") if selected && !selected[:published].nil?
      {label: label, status: status}
    end
  end

  def admin_picture_metadata(picture)
    {
      id: picture.id,
      filename: picture.image.identifier.presence || "—",
      file_type: File.extname(picture.image.identifier.to_s).delete_prefix(".").upcase.presence || t("admin.picture_details.unknown"),
      created_at: picture.created_at&.strftime("%Y-%m-%d %H:%M"),
      updated_at: picture.updated_at&.strftime("%Y-%m-%d %H:%M")
    }
  end

  def admin_delete_confirmation(resource, record)
    "确认删除「#{admin_record_label(resource, record)}」？此操作不能撤销。"
  end

  def admin_status(record, field)
    value = record.public_send(field)
    label = if field == "published"
      value ? "已发布" : "未发布"
    else
      admin_display(record, field)
    end
    tag.span(label, class: "admin-badge #{value ? "admin-badge-positive" : "admin-badge-neutral"}")
  end

  def admin_resource_path(resource, action = nil, record = nil, **options)
    action ||= resource.singleton? ? :edit : :index
    id = record&.id
    id ||= 1 if resource.singleton? && resource.key == "service_files"
    url_for({controller: "/admin/#{resource.key}", action: action, id: id, only_path: true}.merge(options))
  end

  def admin_table_column_class(field, primary, tablet)
    return unless primary
    return "admin-table-primary" if field == primary
    return "admin-table-tablet" if field == tablet

    "admin-table-secondary"
  end

  def admin_field_label(resource, field)
    if resource.key == "tail_home_wallpapers"
      return t("admin.home_wallpaper.fields.#{field}")
    end

    return t("admin.picture_usage.title") if resource.key == "pictures" && field == "usage"
    return t("admin.picture_usage.legacy_news") if resource.key == "pictures" && field == "info_id"
    resource.fields.dig(field, "label") || {"id" => "ID", "created_at" => "留言时间", "spam_score" => "广告评分", "company" => "公司", "name" => "姓名", "message" => "留言", "phone" => "联系电话", "contact_details" => "联系方式", "project_type" => "项目类型", "service_type" => "服务类型", "project_area" => "项目面积", "seo_name" => "页面"}[field] || field.humanize
  end

  def admin_picture_usage_label(usage)
    I18n.with_locale(usage.locale || admin_locale) do
      "#{usage.resource.label} · #{admin_record_label(usage.resource, usage.record)}"
    end
  end

  def admin_picture_usage_path(usage)
    locale = usage.locale || admin_locale
    if usage.resource.allows?(:edit)
      admin_resource_path(usage.resource, :edit, usage.record, locale: locale, anchor: usage.field ? "content-heading" : nil)
    else
      admin_resource_path(usage.resource, :index, nil, locale: locale, anchor: "seo-#{usage.record.id}-heading")
    end
  end

  def admin_options(resource, field)
    case [resource.key, field]
    when ["people", "category"] then [["管理团队", 1], ["专业团队", 2]]
    when ["infos", "category"] then [["公司新闻", 1], ["行业会议", 2], ["专业奖项", 3]]
    when ["works", "city_id"], ["people", "city_ids"] then ::City.order(:id).pluck(:name, :id)
    when ["works", "project_type_ids"] then ::ProjectType.order(:id).pluck(:cn_name, :id)
    when ["works", "residential_type_ids"] then ::ResidentialType.order(:id).pluck(:cn_name, :id)
    when ["publications", "category_status"] then [["专著", "monographs"], ["标准规范", "standard_specification"], ["论文专利", "paper_patent"]]
    else []
    end
  end

  def admin_display(record, field)
    value = record.public_send(field)
    resource = @resource
    if resource && %w[select multiple].include?(resource.fields.dig(field, "type"))
      values = Array(value).map(&:to_s)
      labels = admin_options(resource, field).filter_map { |label, id| label if values.include?(id.to_s) }
      return labels.join("、").presence || "—"
    end
    return "是" if value == true
    return "否" if value == false
    return value.strftime("%Y-%m-%d %H:%M") if value.respond_to?(:strftime)
    value.to_s.presence || "—"
  end

  def admin_upload_preview(upload)
    return unless upload.present? && upload.url.present?
    link = link_to(upload.identifier, upload.url, target: "_blank", rel: "noopener", class: "admin-link break-all text-xs")
    if admin_upload_image?(upload)
      safe_join([image_tag(upload.url, alt: upload.identifier, class: "admin-preview"), link])
    else
      link
    end
  end

  def admin_upload_image?(upload)
    upload.identifier.to_s.match?(/\.(jpe?g|png|gif|webp)\z/i)
  end
end
