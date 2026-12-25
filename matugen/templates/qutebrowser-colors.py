bg = "{{colors.surface.default.hex}}"
bg_alt = "{{colors.surface_container.default.hex}}"
bg_high = "{{colors.surface_container_high.default.hex}}"
fg = "{{colors.on_surface.default.hex}}"
fg_muted = "{{colors.on_surface_variant.default.hex}}"
primary = "{{colors.primary.default.hex}}"
on_primary = "{{colors.on_primary.default.hex}}"
secondary = "{{colors.secondary.default.hex}}"
tertiary = "{{colors.tertiary.default.hex}}"
error = "{{colors.error.default.hex}}"
border = "{{colors.outline_variant.default.hex}}"

# Полоса вкладок
c.colors.tabs.bar.bg = bg
c.colors.tabs.even.bg = bg
c.colors.tabs.even.fg = fg_muted
c.colors.tabs.odd.bg = bg
c.colors.tabs.odd.fg = fg_muted
c.colors.tabs.selected.even.bg = primary
c.colors.tabs.selected.even.fg = on_primary
c.colors.tabs.selected.odd.bg = primary
c.colors.tabs.selected.odd.fg = on_primary
c.colors.tabs.pinned.even.bg = bg_alt
c.colors.tabs.pinned.even.fg = fg
c.colors.tabs.pinned.odd.bg = bg_alt
c.colors.tabs.pinned.odd.fg = fg
c.colors.tabs.pinned.selected.even.bg = primary
c.colors.tabs.pinned.selected.even.fg = on_primary
c.colors.tabs.pinned.selected.odd.bg = primary
c.colors.tabs.pinned.selected.odd.fg = on_primary
c.colors.tabs.indicator.start = tertiary
c.colors.tabs.indicator.stop = primary
c.colors.tabs.indicator.error = error

# Статусбар внизу
c.colors.statusbar.normal.bg = bg
c.colors.statusbar.normal.fg = fg
c.colors.statusbar.insert.bg = tertiary
c.colors.statusbar.insert.fg = on_primary
c.colors.statusbar.command.bg = bg_alt
c.colors.statusbar.command.fg = fg
c.colors.statusbar.passthrough.bg = secondary
c.colors.statusbar.passthrough.fg = on_primary
c.colors.statusbar.url.fg = fg
c.colors.statusbar.url.success.https.fg = primary
c.colors.statusbar.url.error.fg = error
c.colors.statusbar.url.warn.fg = tertiary
c.colors.statusbar.progress.bg = primary

# Меню автодополнения (Completion)
c.colors.completion.fg = fg
c.colors.completion.odd.bg = bg
c.colors.completion.even.bg = bg_alt
c.colors.completion.category.bg = bg_high
c.colors.completion.category.fg = primary
c.colors.completion.category.border.top = border
c.colors.completion.category.border.bottom = border
c.colors.completion.item.selected.bg = primary
c.colors.completion.item.selected.fg = on_primary
c.colors.completion.item.selected.border.top = primary
c.colors.completion.item.selected.border.bottom = primary
c.colors.completion.match.fg = tertiary
c.colors.completion.scrollbar.bg = bg
c.colors.completion.scrollbar.fg = border

# Подсказки ссылок (Hints — по клавише f)
c.colors.hints.bg = primary
c.colors.hints.fg = on_primary
c.colors.hints.match.fg = tertiary

# Всплывающие сообщения и загрузка
c.colors.messages.info.bg = bg_alt
c.colors.messages.info.fg = fg
c.colors.messages.error.bg = error
c.colors.messages.error.fg = on_primary
c.colors.downloads.bar.bg = bg
c.colors.downloads.start.bg = primary
c.colors.downloads.start.fg = on_primary
c.colors.downloads.stop.bg = tertiary
c.colors.downloads.stop.fg = on_primary

# Фон страниц до загрузки
c.colors.webpage.bg = bg
