-- Pull in the wezterm API
local wezterm = require("wezterm")
local act = wezterm.action
-- This will hold the configurations.
local config = wezterm.config_builder()

config.font = wezterm.font("MesloLGS Nerd Font Mono")
config.font_size = 12

config.enable_tab_bar = false

config.window_decorations = "RESIZE"

config.colors = {
	foreground = "#CBE0F0",
	background = "#011423",
	cursor_bg = "#47FF9C",
	cursor_border = "#47FF9C",
	cursor_fg = "#011423",
	selection_bg = "#033259",
	selection_fg = "#CBE0F0",
	ansi = { "#214969", "#E52E2E", "#44FFB1", "#FFE073", "#0FC5ED", "#a277ff", "#24EAF7", "#24EAF7" },
	brights = { "#214969", "#E52E2E", "#44FFB1", "#FFE073", "#A277FF", "#a277ff", "#24EAF7", "#24EAF7" },
}

-- Set a leader key (similar to tmux prefix)
config.leader = { key = "a", mods = "CTRL", timeout_milliseconds = 1000 }

-- Disable default key bindings to avoid conflicts
config.disable_default_key_bindings = true

-- Key bindings for creating, navigating, and closing windows, tabs, and panes
config.keys = {
	-- Create a new tab
	{ key = "t", mods = "CMD", action = act.SpawnTab("CurrentPaneDomain") },
	-- Create a new window
	{ key = "n", mods = "CMD", action = act.SpawnWindow },
	-- Split pane horizontally (leader + |)
	{ key = "|", mods = "ALT | SHIFT", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
	-- Split pane vertically (leader + -)
	{ key = "-", mods = "ALT", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
	-- Navigate between panes (using h,j,k,l like vim/tmux)
	{ key = "h", mods = "ALT", action = act.ActivatePaneDirection("Left") },
	{ key = "l", mods = "ALT", action = act.ActivatePaneDirection("Right") },
	{ key = "k", mods = "ALT", action = act.ActivatePaneDirection("Up") },
	{ key = "j", mods = "ALT", action = act.ActivatePaneDirection("Down") },
	-- Navigate between tabs
	{ key = "h", mods = "CMD|SHIFT", action = act.ActivateTabRelative(-1) },
	{ key = "l", mods = "CMD|SHIFT", action = act.ActivateTabRelative(1) },
	-- Close current pane (no confirmation)
	{ key = "x", mods = "CMD", action = act.CloseCurrentPane({ confirm = false }) },
	-- Close current tab (no confirmation)
	{ key = "w", mods = "CMD", action = act.CloseCurrentTab({ confirm = false }) },
	-- Workspace management
	-- Switch to previous/next workspace
	{ key = "[", mods = "CTRL|SHIFT", action = act.SwitchWorkspaceRelative(-1) },
	{ key = "]", mods = "CTRL|SHIFT", action = act.SwitchWorkspaceRelative(1) },
	-- Show workspace switcher (fuzzy finder)
	{ key = "s", mods = "CTRL|SHIFT", action = act.ShowLauncherArgs({ flags = "FUZZY|WORKSPACES" }) },
	-- Create or switch to a named workspace (e.g., "default")
	{ key = "d", mods = "CTRL|SHIFT", action = act.SwitchToWorkspace({ name = "default" }) },
}

config.window_background_opacity = 0.75
config.macos_window_background_blur = 10

config.native_macos_fullscreen_mode = true

-- Display workspace name in the status bar
--wezterm.on("update-right-status", function(window, pane)
--	window:set_right_status(window:active_workspace())
--end)

-- Example: Set up a workspace on startup
wezterm.on("gui-startup", function(cmd)
	local tab, pane, window = wezterm.mux.spawn_window({ workspace = "default", cwd = wezterm.home_dir })
	window:gui_window():maximize()
end)

return config
