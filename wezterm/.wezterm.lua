local wezterm = require "wezterm"
local config = {}
if wezterm.config_builder then
    config = wezterm.config_builder()
end

function scheme_for_appearance(appearance)
    if appearance:find "Dark" then
        return "Psiriroon Dark"
    else
        return "Psiriroon Light"
    end
end

-- Begin config
config.automatically_reload_config = true

config.wsl_domains = {
    {
        name = "WSL:nppdev",
        distribution = "Ubuntu-nppdev",
        username = "nppdev",
        default_cwd = "/home/nppdev",
        default_prog = { "tmux" },
    },
}
config.default_domain = "WSL:nppdev"

config.initial_cols = 140
config.initial_rows = 35
config.window_padding = {
    left = 0,
    right = 0,
    top = 0,
    bottom = 0,
}
config.window_frame = {
    font = wezterm.font { family = "Segoe UI", weight = 600 },
    font_size = 11.0
}
config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
config.use_resize_increments = true
config.line_height = 1.1
config.front_end = "OpenGL"
config.max_fps = 120

config.font_size = 12
config.font = wezterm.font {
    family = "0xProto Nerd Font",
    harfbuzz_features = { "calt=1", "clig=1", "liga=1", "dlig=1", "ss01=1" },
}

config.color_scheme_dirs = { "C:/Users/kelsow1/.config/wezterm/colors" }
config.color_scheme = scheme_for_appearance(wezterm.gui.get_appearance())

config.enable_tab_bar = true
config.hide_tab_bar_if_only_one_tab = false
config.use_fancy_tab_bar = true

config.hide_mouse_cursor_when_typing = true
config.audible_bell = "Disabled"

config.keys = {
    {
        key = 'C',
        mods = 'CTRL',
        action = wezterm.action.CopyTo 'ClipboardAndPrimarySelection',
    },
}

-- End config
return config