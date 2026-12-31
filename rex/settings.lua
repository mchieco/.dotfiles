local actions = {
  { "client.setting.interface.appearance.scheme", { value = "auto" } },
  { "client.setting.interface.toolbar.layout", { value = "right" } },
  { "client.setting.interface.tabs.color", { value = "active_tabs" } },
  { "client.setting.interface.tabs.shell_icon_theme", { value = "theme_accent" } },
  { "client.setting.interface.panes.density", { value = "comfortable" } },
  { "client.setting.interface.panes.headers", { value = "always_show" } },
  { "client.setting.interface.window.sidebar_text_size", { value = 14 } },
  { "client.setting.interface.app_icon.selection", { value = "shell" } },
  { "client.setting.themes.light.palette", { value = "merino-light" } },
  { "client.setting.terminal.typography.font", { value = "Monaspace Krypton NF" } },
  { "client.setting.terminal.typography.size", { value = 17 } },
  { "client.setting.terminal.cursor.style", { value = "bar" } },
  { "client.setting.terminal.scrolling.smooth", { value = true } },
  { "client.setting.developer.mode.enabled", { value = false } },
  { "client.update.set_channel", { channel = "stable" } },
  { "client.update.set_automation", { level = "install" } },
}

rex.action{
  name = "restore_settings",
  title = "Restore Rex Settings",
  run = function()
    for _, action in ipairs(actions) do
      rex.client.queue(action[1], action[2])
    end
  end,
}
