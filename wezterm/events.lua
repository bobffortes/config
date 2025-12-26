local wezterm = require("wezterm")
local mux = wezterm.mux

-- Maximiza a janela ao iniciar
wezterm.on("gui-startup", function()
  local _, _, window = mux.spawn_window({})
  window:gui_window():maximize()
end)

-- Função para ajustar o tamanho da fonte (opcional, pode ser removida se não usar)
-- function readjust_font_size(window, pane)
--   ... (sua função aqui, se quiser usar) ...
-- end

-- Função para obter o título da aba
local function tab_title(tab_info)
  local title = tab_info.tab_title
  if title and #title > 0 then
    return title
  end
  return tab_info.active_pane.title
end

-- Formatação da tab bar usando as cores do config
wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
  local colors = config.colors
  local title = " " .. tab.tab_index .. ": " .. tab_title(tab) .. " "
  if tab.is_active then
    return {
      { Background = { Color = colors.tab_bar_active_tab_bg } },
      { Foreground = { Color = colors.tab_bar_active_tab_fg } },
      { Text = title },
    }
  else
    return {
      { Background = { Color = colors.tab_bar.inactive_tab.bg_color } },
      { Foreground = { Color = colors.tab_bar.inactive_tab.fg_color } },
      { Text = title },
    }
  end
end)

-- Status bar customizado (opcional, pode remover se não usar)
wezterm.on("update-status", function(window, _)
  local colors = window:effective_config().colors
  local prefix = ""
  if window:leader_is_active() then
    prefix = " LEADER "
  end
  window:set_left_status(wezterm.format {
    { Background = { Color = colors.arrow_foreground_leader or "#61afef" } },
    { Foreground = { Color = colors.arrow_background_leader or "#282c34" } },
    { Text = prefix }
  })
end)