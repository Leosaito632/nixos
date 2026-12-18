-- See https://wiki.hypr.land/configuring/core/rules/
-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

hl.window_rule({
	match = {
		class = "kitty|org.gnome.Nautilus",
	},
	opacity = "0.9 0.8",
	float = true,
	size = { "monitor_w * 0.75", "monitor_h * 0.75" },
	center = true,
})

hl.window_rule({
	match = {
		class = "dev.noctalia.Noctalia",
	},
	float = true,
	size = { "monitor_w * 0.8", "monitor_h * 0.8" },
	center = true,
})

hl.window_rule({
	match = {
		title = "Picture-in-Picture",
	},
	float = true,
	pin = true,
	size = "475, 250",
})

hl.window_rule({
	match = {
		class = "zapfast",
	},
	workspace = "10 silent",
})

hl.window_rule({
	match = {
		class = "quicknote_float",
	},
	size = { "monitor_w * 0.6", "monitor_h * 0.6" },
	opacity = "0.85 0.85",
	workspace = "special:quicknote",
})

hl.window_rule({
	match = {
		class = "steam",
	},
	float = true,
})

hl.window_rule({ match = { content = "game", fullscreen = true }, confine_pointer = true })
