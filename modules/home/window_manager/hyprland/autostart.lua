require("vars")

hl.on("hyprland.start", function()
	hl.dispatch(hl.dsp.focus({ workspace = 1 }))
	hl.exec_cmd(terminal)
	hl.exec_cmd("nm-applet")
	-- hl.exec_cmd(browser) -- Execute waybar, hyprpaper, firefox
	hl.exec_cmd("noctalia")
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")
	hl.exec_cmd("zapfast")
end)
